-- Seamless navigation between Neovim splits and Zellij panes
-- Replaces nvim-tmux-navigation with smart-splits.nvim for Zellij support

return {
  "mrjones2014/smart-splits.nvim",
  lazy = false,
  opts = {
    at_edge = "stop",
    float_win_behavior = "previous",
    disable_multiplexer_nav_when_zoomed = true,
  },
  keys = {
    { "<A-h>", function() require("smart-splits").move_cursor_left() end, desc = "Move to left split/pane" },
    { "<A-j>", function() require("smart-splits").move_cursor_down() end, desc = "Move to below split/pane" },
    { "<A-k>", function() require("smart-splits").move_cursor_up() end, desc = "Move to above split/pane" },
    { "<A-l>", function() require("smart-splits").move_cursor_right() end, desc = "Move to right split/pane" },
    { "<C-S-h>", function() require("smart-splits").resize_left() end, desc = "Resize left" },
    { "<C-S-j>", function() require("smart-splits").resize_down() end, desc = "Resize down" },
    { "<C-S-k>", function() require("smart-splits").resize_up() end, desc = "Resize up" },
    { "<C-S-l>", function() require("smart-splits").resize_right() end, desc = "Resize right" },
  },
}
