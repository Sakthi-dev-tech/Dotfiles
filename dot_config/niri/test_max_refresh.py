import importlib.util
from pathlib import Path
import unittest
from unittest.mock import patch

spec = importlib.util.spec_from_file_location("max_refresh", Path(__file__).with_name("max-refresh.py"))
refresh = importlib.util.module_from_spec(spec)
spec.loader.exec_module(refresh)


def mode(width, height, rate, preferred=False):
    return dict(width=width, height=height, refresh_rate=rate, is_preferred=preferred)


class MaxRefreshTests(unittest.TestCase):
    @patch.object(refresh.subprocess, "run")
    def test_selects_maximum_on_each_display(self, run):
        refresh.apply_modes({
            "eDP-1": dict(current_mode=0, modes=[mode(2880, 1800, 60000, True), mode(2880, 1800, 120000)]),
            "DP-2": dict(current_mode=0, modes=[mode(3840, 2160, 60000, True), mode(1920, 1080, 143912)]),
        })
        self.assertEqual(run.call_args_list[0].args[0][-1], "2880x1800@120.000")
        self.assertEqual(run.call_args_list[1].args[0][-1], "1920x1080@143.912")

    @patch.object(refresh.subprocess, "run")
    def test_preserves_resolution_on_ties_and_skips_disabled_or_optimal(self, run):
        modes = [mode(1920, 1080, 120000), mode(2880, 1800, 120000)]
        refresh.apply_modes({
            "disabled": dict(current_mode=None, modes=modes),
            "optimal": dict(current_mode=1, modes=modes),
            "empty": dict(current_mode=None, modes=[]),
            "upgrade": dict(current_mode=0, modes=modes),
        })
        run.assert_called_once_with(["niri", "msg", "output", "upgrade", "mode", "2880x1800@120.000"], check=True)


if __name__ == "__main__":
    unittest.main()
