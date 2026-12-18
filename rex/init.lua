-- Rex config.

-- Prefix ctrl+s (tmux-style)
rex.bind("ctrl+s>ctrl+s", "pane.send_key", { key = "ctrl+s" })
rex.bind("ctrl+s>r", "client.config.reload")
rex.bind("ctrl+s>x", "pane.close")
rex.bind("ctrl+s>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+s>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+s>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+s>l", "pane.focus", { direction = "right" })

-- Alt+hjkl passthrough
rex.bind("alt+h", "pane.send_key", { key = "h" })
rex.bind("alt+j", "pane.send_key", { key = "j" })
rex.bind("alt+k", "pane.send_key", { key = "k" })
