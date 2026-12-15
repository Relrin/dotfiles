-- Options are automatically loaded before lazy.nvim startup.
-- LazyVim defaults: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Only the settings that differ from those defaults are listed here.

-- <space> is the leader key (LazyVim default), use it as the local leader as well
vim.g.maplocalleader = " "

local opt = vim.opt

opt.relativenumber = false -- absolute line numbers only
opt.conceallevel = 3 -- fully hide the concealed markup (e.g. * for bold and italic)

-- Code editing
opt.tabstop = 4 -- number of columns occupied by a tab
opt.shiftwidth = 4 -- width for autoindents
