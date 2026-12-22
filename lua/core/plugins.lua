
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	
	{
		'nvim-treesitter/nvim-treesitter',
		opts = {
			ensure_installed = {
				"bash",
				"css",
				"dockerfile",
				"html",
				"javascript",
				"json",
				"json5",
				"lua",
				"python",
				"vim",
				"yaml",
				"c",
				"go",
				"rust",
			},

			sync_install = false,
			auto_install = true,
			highlight = {
				enable = true,
			},
		},
	},
	{ 'neovim/nvim-lspconfig' },
	{ 'williamboman/mason.nvim' },
	{ 'williamboman/mason-lspconfig.nvim' },

	-- Autocomplete support
	{ 'hrsh7th/cmp-nvim-lsp' },
	{ 'hrsh7th/cmp-buffer' },
	{ 'hrsh7th/cmp-path' },
	{ 'hrsh7th/cmp-cmdline' },
	{ 'hrsh7th/nvim-cmp' },
	{ 'L3MON4D3/LuaSnip' },
	{ 'saadparwaiz1/cmp_luasnip' },
    
	{
		'nvim-telescope/telescope.nvim', tag = '0.1.6',
		dependencies = { 'nvim-lua/plenary.nvim' }
	},

	{
	  'nvimdev/dashboard-nvim',
	  event = 'VimEnter',
	  config = function()
	    require('dashboard').setup {
	      -- config
	    }
	  end,
	  dependencies = { {'nvim-tree/nvim-web-devicons'}}
	},

	{ 'Eandrju/cellular-automaton.nvim' },
	{ 'norcalli/nvim-colorizer.lua' },

    -- lua/core/plugins.lua
    -- {
    --   "jake-stewart/multicursor.nvim",
    --   branch = "1.0",
    --   config = function()
    --     require("multicursor-nvim").setup()
    --     local mc = require("multicursor-nvim")
    --     -- Добавлять курсор на следующее вхождение (как в VS Code)
    --     vim.keymap.set({ "n", "v" }, "<M-d>", function() mc.matchAddCursor(1) end)
    --     -- Очистка курсоров по Esc в нормальном режиме
    --     vim.keymap.set({ "n", "v" }, "<Esc>", function() mc.clearCursors() end, { silent = true })
    --
    --     -- Добавить курсор на предыдущее вхождение
    --     -- vim.keymap.set({ "n", "v" }, "<C-S-d>", function() mc.addCursor(-1) end)
    --     -- -- Выбрать ВСЕ вхождения сразу
    --     -- vim.keymap.set({ "n", "v" }, "<C-A-d>", function() mc.matchAddCursor(1) end)
    --     -- -- Курсор выше/ниже
    --     -- vim.keymap.set({ "n", "v" }, "<C-Up>", function() mc.addCursorToNearestMatch(-1) end)
    --     -- vim.keymap.set({ "n", "v" }, "<C-Down>", function() mc.addCursorToNearestMatch(1) end)
    --   end,
    -- },

	{
	    'nvim-lualine/lualine.nvim',
	    dependencies = { 'nvim-tree/nvim-web-devicons' }
	},

	{
	  "folke/todo-comments.nvim",
	  dependencies = { "nvim-lua/plenary.nvim" },
	  opts = {
	    -- your configuration comes here
	    -- or leave it empty to use the default settings
	    -- refer to the configuration section below
	  }
	},

	{ "ellisonleao/gruvbox.nvim", priority = 1000 , config = true, opts = ...},
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },

	{
	  "max397574/better-escape.nvim",
	  config = function()
  	    require("better_escape").setup({
  	    	mapping = {"jk"},
  	    	timeout = vim.o.timeoutlen, -- the time in which the keys must be hit in ms. Use option timeoutlen by default
    	    clear_empty_lines = false, -- clear line after escaping if there is only whitespace
    	    keys = "<Esc>",
  	    })
  	  end
	},

	{
	    'numToStr/Comment.nvim',
	    opts = {
	        -- add any options here
	    },
	    lazy = false,
	},

	{'akinsho/bufferline.nvim', version = "*", dependencies = 'nvim-tree/nvim-web-devicons'},

	{
	  "nvim-tree/nvim-tree.lua",
	  version = "*",
	  lazy = false,
	  dependencies = {
	    "nvim-tree/nvim-web-devicons",
	  },
	  config = function()
	    require("nvim-tree").setup {}
	  end,
	},

	{
	    'dense-analysis/ale',
	    config = function()
	        -- Configuration goes here.
	        local g = vim.g
	
	        g.ale_linters = {
	        	python = {'mypy'},
	        }
	    end
	},

	{ 'RRethy/vim-illuminate' },

	{
	    "vhyrro/luarocks.nvim",
	    priority = 1001, -- this plugin needs to run before anything else
	    opts = {
	        rocks = { "magick" },
	    },
	},

	{
	 "folke/trouble.nvim",
	 dependencies = { "nvim-tree/nvim-web-devicons" },
	 opts = {
	  -- your configuration comes here
	  -- or leave it empty to use the default settings
	  -- refer to the configuration section below
	 },
	},

	{
        'akinsho/toggleterm.nvim',
        version = "*",
        config = true
    },

	{
	  "folke/which-key.nvim",
	  event = "VeryLazy",
	  init = function()
	    vim.o.timeout = true
	    vim.o.timeoutlen = 100
	  end,
	  opts = {
	    -- your configuration comes here
	    -- or leave it empty to use the default settin s
	    -- refer to the configuration section below
	  }
	},

	-- Выравнивание и перемещение текста
	-- Автоматическое открытие фигурных скобок, кавычек и т.д
	{ 'echasnovski/mini.nvim', version = false },
	{ 'echasnovski/mini.move', version = false },
	{ 'echasnovski/mini.pairs', version = false },

}, {
    git = {
        default_url_format = 'git@github.com:%s'
    }
})
