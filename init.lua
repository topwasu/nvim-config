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

-- Setup mapleader before lazy so mappings are correct
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Enable true term colors
vim.opt.termguicolors = true

-- Display line numbers
vim.opt.number = true

-- Keep cursor vertically centered
vim.opt.scrolloff = 999

-- Setup lazy.nvim and load plugins
require("lazy").setup({
  spec = {
    -- Rose Pine Color Scheme
    {
      "rose-pine/neovim",
      name = "rose-pine",
      lazy = false,
      priority = 1000,
      config = function()
        require("rose-pine").setup({
          variant = "moon", -- auto, main, moon, or dawn
          dark_variant = "moon", -- main, moon, or dawn
          dim_inactive_windows = false,
          extend_background_behind_templates = true,
          enable = {
            terminal = true,
            legacy_bar = false,
            migrations = true,
          },
          styles = {
            bold = true,
            italic = false,
            transparency = true,
          },
        })
        vim.cmd("colorscheme rose-pine-moon")
      end,
    },

    -- Plenary (Required dependency for Telescope and Neogit)
    { "nvim-lua/plenary.nvim" },

    -- Optional web devicons for Telescope UI
    { "nvim-tree/nvim-web-devicons", opts = {} },

    -- Telescope (with live_grep support)
    {
      "nvim-telescope/telescope.nvim",
      tag = "0.1.8",
      dependencies = { "nvim-lua/plenary.nvim" },
      config = function()
        local telescope = require("telescope")
        telescope.setup({})

        local builtin = require("telescope.builtin")
        vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
        vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
        vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
        vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
      end,
    },

    -- Diffview (Recommended for Neogit diff integration)
    { "sindrets/diffview.nvim" },

    -- Neogit
    {
      "NeogitOrg/neogit",
      dependencies = {
        "nvim-lua/plenary.nvim",
        "sindrets/diffview.nvim",
        "nvim-telescope/telescope.nvim",
      },
      config = function()
        local neogit = require("neogit")
        neogit.setup({})

        vim.keymap.set("n", "<leader>gs", neogit.open, { desc = "Open Neogit status" })
      end,
    },
  },
  install = { colorscheme = { "rose-pine-moon" } },
  checker = { enabled = true }, -- Automatically check for plugin updates
})
