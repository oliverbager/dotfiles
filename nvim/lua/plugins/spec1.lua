local gwidth = vim.api.nvim_list_uis()[1].width
local gheight = vim.api.nvim_list_uis()[1].height
local width = 60
local height = 20

return {

-- colorscheme
{
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        vim.cmd([[colorscheme tokyonight]])
    end,
},

-- file tree
{ 
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup {
      view = {
        float = {
          enable = true,
          open_win_config = {
            relative = "editor",
            width = width,
            height = height,
            row = (gheight - height) * 0.4,
            col = (gwidth - width) * 0.5,
          },
        },
      },
    }
  end,
},

-- auto close parentheses etc.
{ "jiangmiao/auto-pairs" },

-- statusline
{ 
    "itchyny/lightline.vim",
    config = function()
        vim.g.lightline = {
            colorscheme = 'tokyonight',
        }
    end,
},

-- snippets
{ 
    "lervag/vimtex", 
    lazy=false,
    config = function()
        vim.g.vimtex_quickfix_mode = 0
        -- vim.g.vimtex_view_method = "sioyek"
        -- vim.g.vimtex_view_method = "sioyek.exe"
        -- vim.g.vimtex_callback_progpath = "wsl nvim"
    end,
},

{ 
    "L3MON4D3/LuaSnip",
    config = function()
	local fmt = require("luasnip.extras.fmt").fmt
	local ls = require("luasnip")
	local conds = require("luasnip.extras.conditions.expand")
	local i = ls.insert_node
	local s = ls.snippet
	ls.config.setup({
	    enable_autosnippets = true,
        })
    end,
},

}
