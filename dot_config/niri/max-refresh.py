"""Keep enabled Niri outputs at their highest advertised refresh rate."""

import fcntl
import json
import os
from pathlib import Path
import subprocess
import sys
import time


def apply_modes(outputs):
    for name, output in outputs.items():
        modes = output["modes"]
        current = output["current_mode"]
        if current is None or not modes:
            continue  # Leave disabled displays disabled.
        best = max(
            range(len(modes)),
            key=lambda i: (
                modes[i]["refresh_rate"],
                modes[i]["width"] * modes[i]["height"],
                modes[i]["is_preferred"],
            ),
        )
        if current == best:
            continue
        mode = modes[best]
        rate = mode["refresh_rate"]
        setting = f'{mode["width"]}x{mode["height"]}@{rate // 1000}.{rate % 1000:03d}'
        subprocess.run(["niri", "msg", "output", name, "mode", setting], check=True)


def main():
    with (Path(os.environ["XDG_RUNTIME_DIR"]) / "niri-max-refresh.lock").open("w") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            return
        previous = None
        # Niri's event stream does not report output changes; poll for hotplug.
        while Path(os.environ["NIRI_SOCKET"]).exists():
            try:
                snapshot = subprocess.check_output(["niri", "msg", "-j", "outputs"])
                if snapshot != previous:
                    previous = snapshot  # Do not repeatedly retry a rejected mode.
                    apply_modes(json.loads(snapshot))
            except (OSError, subprocess.CalledProcessError, ValueError) as error:
                print(f"niri-max-refresh: {error}", file=sys.stderr, flush=True)
            time.sleep(5)


if __name__ == "__main__":
    main()
