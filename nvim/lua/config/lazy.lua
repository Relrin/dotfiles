-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- LazyVim itself and its default plugins
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- LazyVim extras. More can be toggled at runtime with `:LazyExtras`
    { import = "lazyvim.plugins.extras.coding.mini-surround" }, -- gsa / gsd / gsr surround actions
    { import = "lazyvim.plugins.extras.ui.treesitter-context" }, -- sticky function/class header

    -- Own plugins and overrides of the LazyVim defaults (lua/plugins/*.lua)
    { import = "plugins" },
  },
  defaults = {
    -- Only LazyVim plugins are lazy-loaded by default, own plugins are loaded during startup
    lazy = false,
    -- Always use the latest git commit: a lot of plugins have outdated releases
    version = false,
  },
  install = { colorscheme = { "catppuccin", "habamax" } },
  checker = {
    enabled = true, -- check for plugin updates periodically
    notify = false, -- but stay quiet about it (the statusline shows the pending updates)
  },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
