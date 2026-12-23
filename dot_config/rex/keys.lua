-- Herdr spaces correspond to Rex sessions, in sidebar order.
rex.action{
  name = "goto_session",
  title = "Go to Session by Number",
  args = { index = "integer" },
  run = function(_, args)
    local result, err = rex.call("session.list")
    if err then error(err) end
    local session = result.sessions[args.index]
    if session then
      rex.client.queue("session.select", { session_id = session.session_id })
    end
  end,
}

for i = 1, 9 do
  rex.bind("ctrl+" .. i, "goto_session", { index = i })
  rex.bind("alt+" .. i, "client.tab.goto", { index = i })
end

rex.bind("ctrl+[", "session.previous")
rex.bind("ctrl+]", "session.next")
rex.bind("ctrl+shift+n", "session.new")
rex.bind("shift+f2", "session.rename")

rex.bind("alt+[", "client.tab.previous")
rex.bind("alt+]", "client.tab.next")
rex.bind("ctrl+shift+tab", "client.tab.previous")
rex.bind("ctrl+tab", "client.tab.next")
rex.bind("ctrl+shift+c", "client.tab.new")
rex.bind("ctrl+shift+w", "client.tab.close")
rex.bind("ctrl+shift+,", "client.tab.rename")

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("alt+" .. key, "pane.focus." .. direction)
  rex.bind("alt+shift+" .. key, "pane.move." .. direction)
end
-- Rex matches unshifted keys: % and " on a US keyboard.
rex.bind("ctrl+shift+5", "pane.split.right")
rex.bind("ctrl+shift+'", "pane.split.down")
rex.bind("ctrl+shift+x", "pane.close")
rex.bind("ctrl+shift+z", "pane.zoom")

rex.bind("ctrl+shift+=", "client.font.increase")
rex.bind("ctrl+=", "client.font.increase")
rex.bind("ctrl+-", "client.font.decrease")
rex.bind("ctrl+0", "client.font.reset")
rex.bind("ctrl+shift+p", "client.palette.toggle")
rex.bind("ctrl+shift+b", "client.sidebar.toggle")
rex.bind("ctrl+shift+k", "pane.go_to")
rex.bind("ctrl+,", "client.settings")
rex.bind("ctrl+shift+/", "client.url.open", { url = "https://www.superlogical.com/rex/docs/reference/mac-actions" })

rex.bind("ctrl+backspace", "pane.send_key", { key = "ctrl+w" })
rex.bind("ctrl+left", "pane.send_key", { key = "alt+b" })
rex.bind("ctrl+right", "pane.send_key", { key = "alt+f" })
rex.bind("ctrl+shift+f", "client.find.open")
rex.bind("ctrl+insert", "pane.copy")
rex.bind("shift+insert", "pane.paste")
rex.bind("ctrl+shift+v", "pane.paste")
rex.bind("ctrl+v", "pane.paste")
