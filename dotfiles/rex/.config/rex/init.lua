-- Migrated from ~/.config/tmux/tmux.conf and ~/.config/kitty/kitty.conf

-- tmux (prefix ctrl+a)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>q", "pane.close")
rex.bind("ctrl+a>[", "pane.copy_mode.enter")

-- Repeatable bindings (tmux bind -r): ctrl+a then shift+h/j/k/l resizes and
-- enters repeat mode, where shift+h/j/k/l keep resizing; enter or escape leaves
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.action{
  name = "resize_repeat",
  title = "Resize Pane and Repeat",
  args = { direction = "string" },
  run = function(ctx, args)
    rex.client.queue("pane.resize", { amount = 5, direction = args.direction })
    rex.client.queue("client.mode.enter", { name = "repeat" })
  end,
}
rex.bind("ctrl+a>shift+h", "resize_repeat", { direction = "left" })
rex.bind("ctrl+a>shift+j", "resize_repeat", { direction = "down" })
rex.bind("ctrl+a>shift+k", "resize_repeat", { direction = "up" })
rex.bind("ctrl+a>shift+l", "resize_repeat", { direction = "right" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- vim-tmux-navigator: ctrl+h/j/k/l pass through to vim and fzf, which move
-- between their own splits and call `rex focus` at the edge; elsewhere they
-- move between Rex panes
local terminal = "com.superlogical.terminal"
local nav_keys = { left = "h", down = "j", up = "k", right = "l" }

-- Same programs as tmux.conf's vim_pattern: (g)(.)view|l?n?vim?x?|fzf, optional diff/-wrapped
local function wants_ctrl_hjkl(name)
  name = (name or ""):match("[^/]*$"):gsub("^%.", ""):gsub("%-wrapped$", ""):gsub("diff$", "")
  return name == "fzf" or name == "view" or name == "gview"
    or name:match("^g?l?n?vim?x?$") ~= nil
end

rex.action{
  name = "navigate",
  title = "Navigate Pane or Vim Split",
  args = { direction = "string" },
  run = function(ctx, args)
    local p = rex.block.call(terminal, "process", { block_id = ctx.block_id })
    local fg = p and p.foreground
    if fg and (wants_ctrl_hjkl(fg.argv0) or wants_ctrl_hjkl(fg.name)) then
      rex.client.queue("pane.send_key", { key = "ctrl+" .. nav_keys[args.direction] })
    else
      rex.client.queue("pane.focus", { direction = args.direction })
    end
  end,
}
for dir, k in pairs(nav_keys) do
  rex.bind("ctrl+" .. k, "navigate", { direction = dir })
end
