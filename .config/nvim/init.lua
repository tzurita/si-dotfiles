-- ~/.config/nvim/init.lua
-- Simple, Fast, No-Compiler Required

-- Line numbers and UI
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Map leader to space
vim.g.mapleader = " "

-- Basic Keymaps
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex) -- File explorer
vim.keymap.set("n", "<C-s>", ":w<CR>")        -- Save with Ctrl-S

-- Bootstrap lazy.nvim (Plugin Manager)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Pure Lua Plugins (Low Dependency)
require("lazy").setup({
--  "ellisonleao/gruvbox.nvim",     -- Amazing Theme
  "NTBBloodbath/doom-one.nvim",     -- Amazing Theme
  "nvim-lualine/lualine.nvim",    -- Fast Status Line
  "akinsho/bufferline.nvim",     -- Tabs at the top
  "nvim-lua/plenary.nvim",       -- Required by many things
})

-- Load Theme
-- vim.cmd([[colorscheme gruvbox]])
-- vim.cmd([[colorscheme gruvbox]])
vim.cmd([[colorscheme doom-one]])
require('lualine').setup()
require('bufferline').setup()
