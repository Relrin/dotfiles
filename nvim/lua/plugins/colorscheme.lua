return {
  -- catppuccin is the only colorscheme in use
  { "folke/tokyonight.nvim", enabled = false },

  -- the plugin integrations are already configured by LazyVim
  {
    "catppuccin/nvim",
    name = "catppuccin",
    opts = {
      flavour = "mocha",
    },
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
