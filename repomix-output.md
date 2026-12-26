This file is a merged representation of the entire codebase, combined into a single document by Repomix.
The content has been processed where security check has been disabled.

# File Summary

## Purpose
This file contains a packed representation of the entire repository's contents.
It is designed to be easily consumable by AI systems for analysis, code review,
or other automated processes.

## File Format
The content is organized as follows:
1. This summary section
2. Repository information
3. Directory structure
4. Repository files (if enabled)
5. Multiple file entries, each consisting of:
  a. A header with the file path (## File: path/to/file)
  b. The full contents of the file in a code block

## Usage Guidelines
- This file should be treated as read-only. Any changes should be made to the
  original repository files, not this packed version.
- When processing this file, use the file path to distinguish
  between different files in the repository.
- Be aware that this file may contain sensitive information. Handle it with
  the same level of security as you would the original repository.

## Notes
- Some files may have been excluded based on .gitignore rules and Repomix's configuration
- Binary files are not included in this packed representation. Please refer to the Repository Structure section for a complete list of file paths, including binary files
- Files matching default ignore patterns are excluded
- Security check has been disabled - content may contain sensitive information
- Files are sorted by Git change count (files with more changes are at the bottom)

# Directory Structure
```
Images/
  1.png
  2.png
  3.png
  4.png
  5.png
lua/
  core/
    colors.lua
    configs.lua
    mappings.lua
    plugins.lua
  plugins/
    bufferline.lua
    cellular.lua
    cmp.lua
    colorizer.lua
    comment.lua
    dashboard.lua
    lsp.lua
    lualine.lua
    mason-lspconfig.lua
    mason.lua
    mini.lua
    nvim-tree.lua
    telescope.lua
    todo.lua
    toggleterm.lua
    treesitter.lua
    trouble.lua
    whichkey.lua
init.lua
README.md
repomix.config.json
```

# Files

## File: lua/core/colors.lua
```lua
require('catppuccin').setup({
    no_italic = true
})

function SetColor()
	-- Option 1
	-- vim.o.background = "dark"
	-- vim.cmd([[colorscheme gruvbox]])	

	-- Option 2
	vim.cmd.colorscheme "catppuccin"
end

SetColor()
```

## File: lua/core/mappings.lua
```lua
vim.g.mapleader = " "

-- Quit
vim.keymap.set('n', '<C-q>', '<cmd>:q<CR>')

-- Copy all text
vim.keymap.set('n', '<C-a>', '<cmd>%y+<CR>')

-- Saving a file via Ctrl+S
vim.keymap.set('i', '<C-s>', '<cmd>:w<CR>')
vim.keymap.set('n', '<C-s>', '<cmd>:w<CR>')

-- NvimTree
vim.keymap.set('n', '<leader>t', ':NvimTreeToggle<CR>')
vim.keymap.set('n', '<leader>tf', ':NvimTreeFocus<CR>')

-- My command: Tyig
-- Назначаем хоткей для выполнения команды ':Tyig'
vim.keymap.set('n', '<leader>h',':Tyig<CR>')

-- BufferLine
vim.keymap.set('n','<Tab>', ':BufferLineCycleNext<CR>')
vim.keymap.set('n','<leader><Tab>', ':BufferLineCyclePrev<CR>')
vim.keymap.set('n', '<C-H>', ':BufferLineCloseOthers<CR>')
-- Закрытие текущего буфер
vim.keymap.set('n', '<leader><Esc>', ':bd<CR>')
-- подвинуть в право влево вкладку
-- vim.keymap.set('n', '<C-.>', ':BufferLineMoveNext<CR>')
-- vim.keymap.set('n', '<C-,>', ':BufferLineMovePrev<CR>')

-- TodoList
vim.keymap.set('n', '<leader>nl', ':TodoTelescope<CR>')

-- ToggleTerm
vim.keymap.set('n', '<leader>s', ':ToggleTerm direction=float<CR>')
```

## File: lua/plugins/bufferline.lua
```lua
vim.opt.termguicolors = true
require("bufferline").setup({
     
})
```

## File: lua/plugins/cellular.lua
```lua
local config = {
    fps = 50,
    name = 'slide',
}

-- update function
config.update = function (grid)
    for i = 1, #grid do
        local prev = grid[i][#(grid[i])]
        for j = 1, #(grid[i]) do
            grid[i][j], prev = prev, grid[i][j]
        end
    end
    return true
end

require("cellular-automaton").register_animation(config)
```

## File: lua/plugins/colorizer.lua
```lua
require'colorizer'.setup()
```

## File: lua/plugins/comment.lua
```lua
require('Comment').setup()

-- `gcc` - Toggles the current line using linewise comment
-- `gbc` - Toggles the current line using blockwise comment
-- `[count]gcc` - Toggles the number of line given as a prefix-count using linewise
-- `[count]gbc` - Toggles the number of line given as a prefix-count using blockwise
-- `gc[count]{motion}` - (Op-pending) Toggles the region using linewise comment
-- `gb[count]{motion}` - (Op-pending) Toggles the region using blockwise comment
```

## File: lua/plugins/dashboard.lua
```lua
local function default_header()
    return {
        '', '', '',
        ' ██████╗ ███████╗███╗   ██╗███████╗███████╗██╗███████╗',
        '██╔════╝ ██╔════╝████╗  ██║██╔════╝██╔════╝██║██╔════╝',
        '██║  ███╗█████╗  ██╔██╗ ██║█████╗  ███████╗██║███████╗',
        '██║   ██║██╔══╝  ██║╚██╗██║██╔══╝  ╚════██║██║╚════██║',
        '╚██████╔╝███████╗██║ ╚████║███████╗███████║██║███████║',
        ' ╚═════╝ ╚══════╝╚═╝  ╚═══╝╚══════╝╚══════╝╚═╝╚══════╝',
        '', '', ''
    }
end

require('dashboard').setup {
    theme = 'doom',
    config = {
        header = default_header(),
        center = {
            {
                icon = '󰈞 ',
                icon_hl = 'Title',
                desc = 'Find files',
                desc_hl = 'String',
                key = 'f',
                keymap = 'SPC f f',
                key_hl = 'Number',
                action = ':Telescope find_files'
            }, {
				icon = '󰱾 ',
                icon_hl = 'Title',
                desc = 'Open recently',
                desc_hl = 'String',
                key = 'r',
                keymap = 'SPC f r',
                key_hl = 'Number',
                action = ':Telescope oldfiles'
            }, {
                icon = ' ',
                icon_hl = 'Title',
                desc = 'Find text',
                desc_hl = 'String',
                key = 'w',
                keymap = 'SPC f w',
                key_hl = 'Number',
                action = ':Telescope live_grep'
            }, {
                icon = ' ',
                icon_hl = 'Title',
                desc = 'Git Braches',
                desc_hl = 'String',
                key = 'b',
                keymap = 'SPC g b',
                key_hl = 'Number',
                action = ':Telescope git_branches'
            }

        }
    }
}
```

## File: lua/plugins/mason.lua
```lua
require("mason").setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        }
    }
})
```

## File: lua/plugins/mini.lua
```lua
require('mini.move').setup()
require('mini.pairs').setup()
```

## File: lua/plugins/nvim-tree.lua
```lua
require("nvim-tree").setup()
```

## File: lua/plugins/todo.lua
```lua
require("todo-comments").setup{
  signs = true, -- show icons in the signs column
  sign_priority = 8, -- sign priority
  -- keywords recognized as todo comments
  keywords = {
    FIX = {
      icon = " ", -- icon used for the sign, and in search results
      color = "error", -- can be a hex color, or a named color (see below)
      alt = { "FIXME", "BUG", "FIXIT", "ISSUE" }, -- a set of other keywords that all map to this FIX keywords
      -- signs = false, -- configure signs for some keywords individually
    },
    TODO = { icon = " ", color = "info" },
    HACK = { icon = " ", color = "warning" },
    WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
    PERF = { icon = " ", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
    NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
  },
  merge_keywords = true, -- when true, custom keywords will be merged with the defaults
  -- highlighting of the line containing the todo comment
  -- * before: highlights before the keyword (typically comment characters)
  -- * keyword: highlights of the keyword
  -- * after: highlights after the keyword (todo text)
  highlight = {
    before = "", -- "fg" or "bg" or empty
    keyword = "wide", -- "fg", "bg", "wide" or empty. (wide is the same as bg, but will also highlight surrounding characters)
    after = "fg", -- "fg" or "bg" or empty
    pattern = [[.*<(KEYWORDS)\s*:]], -- pattern or table of patterns, used for highlightng (vim regex)
    comments_only = true, -- uses treesitter to match keywords in comments only
    max_line_len = 400, -- ignore lines longer than this
    exclude = {}, -- list of file types to exclude highlighting
  },
  -- list of named colors where we try to extract the guifg from the
  -- list of hilight groups or use the hex color if hl not found as a fallback
  colors = {
    error = { "LspDiagnosticsDefaultError", "ErrorMsg", "#DC2626" },
    warning = { "LspDiagnosticsDefaultWarning", "WarningMsg", "#FBBF24" },
    info = { "LspDiagnosticsDefaultInformation", "#2563EB" },
    hint = { "LspDiagnosticsDefaultHint", "#10B981" },
    default = { "Identifier", "#7C3AED" },
  },
  search = {
    command = "rg",
    args = {
      "--color=never",
      "--no-heading",
      "--with-filename",
      "--line-number",
      "--column",
    },
    -- regex that will be used to match keywords.
    -- don't replace the (KEYWORDS) placeholder
    pattern = [[\b(KEYWORDS):]], -- ripgrep regex
    -- pattern = [[\b(KEYWORDS)\b]], -- match without the extra colon. You'll likely get false positives
  },
}
```

## File: lua/plugins/toggleterm.lua
```lua
require("toggleterm").setup({

})

function _G.set_terminal_keymaps()
  local opts = {buffer = 0}
  vim.keymap.set('t', '<esc>', [[<C-\><C-n>]], opts)
  vim.keymap.set('t', 'jk', [[<C-\><C-n>]], opts)
  -- vim.keymap.set('t', '<C-h>', [[<Cmd>wincmd h<CR>]], opts)
  -- vim.keymap.set('t', '<C-j>', [[<Cmd>wincmd j<CR>]], opts)
  -- vim.keymap.set('t', '<C-k>', [[<Cmd>wincmd k<CR>]], opts)
  -- vim.keymap.set('t', '<C-l>', [[<Cmd>wincmd l<CR>]], opts)
  -- vim.keymap.set('t', '<C-w>', [[<C-\><C-n><C-w>]], opts)
end

-- if you only want these mappings for toggle term use term://*toggleterm#* instead
vim.cmd('autocmd! TermOpen term://* lua set_terminal_keymaps()')
```

## File: lua/plugins/trouble.lua
```lua
require("trouble").setup {
  position = "bottom", -- position of the list can be: bottom, top, left, right
  height = 10, -- height of the trouble list when position is top or bottom
  width = 50, -- width of the list when position is left or right
  icons = true, -- use devicons for filenames
  mode = "workspace_diagnostics", -- "lsp_workspace_diagnostics", "lsp_document_diagnostics", "quickfix", "lsp_references", "loclist"
  fold_open = "", -- icon used for open folds
  fold_closed = "", -- icon used for closed folds
  group = true, -- group results by file
  padding = true, -- add an extra new line on top of the list
  action_keys = { -- key mappings for actions in the trouble list
      -- map to {} to remove a mapping, for example:
      -- close = {},
      close = "q", -- close the list
      cancel = "<esc>", -- cancel the preview and get back to your last window / buffer / cursor
      refresh = "r", -- manually refresh
      jump = {"<cr>", "<tab>"}, -- jump to the diagnostic or open / close folds
      open_split = { "<c-x>" }, -- open buffer in new split
      open_vsplit = { "<c-v>" }, -- open buffer in new vsplit
      open_tab = { "<c-t>" }, -- open buffer in new tab
      jump_close = {"o"}, -- jump to the diagnostic and close the list
      toggle_mode = "m", -- toggle between "workspace" and "document" diagnostics mode
      toggle_preview = "P", -- toggle auto_preview
      hover = "K", -- opens a small popup with the full multiline message
      preview = "p", -- preview the diagnostic location
      close_folds = {"zM", "zm"}, -- close all folds
      open_folds = {"zR", "zr"}, -- open all folds
      toggle_fold = {"zA", "za"}, -- toggle fold of current file
      previous = "k", -- preview item
      next = "j" -- next item
  },
  indent_lines = true, -- add an indent guide below the fold icons
  auto_open = false, -- automatically open the list when you have diagnostics
  auto_close = false, -- automatically close the list when you have no diagnostics
  auto_preview = true, -- automatically preview the location of the diagnostic. <esc> to close preview and go back to last window
  auto_fold = false, -- automatically fold a file trouble list at creation
  auto_jump = {"lsp_definitions"}, -- for the given modes, automatically jump if there is only a single result
  signs = {
      -- icons / text used for a diagnostic
      error = "",
      warning = "",
      hint = "󰋗",
      information = "",
      other = ""
  },
  use_lsp_diagnostic_signs = false -- enabling this will use the signs defined in your lsp client
}
```

## File: lua/plugins/whichkey.lua
```lua
local wk = require("which-key")

wk.register({
	f = {
		name = "Find",
		f = {"Find File"},
		t = {"Find Text"},
		b = {"Find Buffer"},
		h = {"Find Help"},
	},

	g = {
		name = "Git",
		b = "Open Branches",
		c = "Open Commits",
		s = "Open Status",
	},

    e = {"Open Diagnostic Window"},

    C = {
        name = "LSP",
        D = "Declaration",
        f = "Definition",
        k = "Hover",
    },
    
    Tab = {"PrevTab"},
    Esc = {"CloseTab"},

    t = {
        name = "NvimTree",
        t = "Tree Toggle",
        f = "Tree Focus",
    },

    n = {
        name = "TodoList",
        l = "Open List"
    },

    s = {"Open Terminal"},

    r = {"Ruff"},

    c = {
        name = "Color Schemes",
        s = "Open"
    }

}, {prefix = "<leader>"})
```

## File: repomix.config.json
```json
{
  "$schema": "https://repomix.com/schemas/latest/schema.json",
  "input": {
    "maxFileSize": 52428800
  },
  "output": {
    "filePath": "repomix-output.md",
    "style": "markdown",
    "parsableStyle": false,
    "fileSummary": true,
    "directoryStructure": true,
    "files": true,
    "removeComments": false,
    "removeEmptyLines": false,
    "compress": false,
    "topFilesLength": 200,
    "showLineNumbers": false,
    "truncateBase64": false,
    "copyToClipboard": false,
    "includeFullDirectoryStructure": false,
    "tokenCountTree": true,
    "git": {
      "sortByChanges": true,
      "sortByChangesMaxCommits": 100,
      "includeDiffs": false,
      "includeLogs": false,
      "includeLogsCount": 50
    }
  },
  "include": [],
  "ignore": {
    "useGitignore": false,
    "useDotIgnore": true,
    "useDefaultPatterns": true,
    "customPatterns": []
  },
  "security": {
    "enableSecurityCheck": false
  },
  "tokenCount": {
    "encoding": "o200k_base"
  }
}
```

## File: lua/plugins/cmp.lua
```lua
local cmp = require 'cmp'

cmp.setup({
    snippet = {
        -- REQUIRED - you must specify a snippet engine
        expand = function(args)
            -- vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
            require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
            -- require('snippy').expand_snippet(args.body) -- For `snippy` users.
            -- vim.fn["UltiSnips#Anon"](args.body) -- For `ultisnips` users.
        end

    },
    window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered()
    },
    mapping = cmp.mapping.preset.insert({
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<CR>'] = cmp.mapping.confirm({select = true}),
        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            else
                fallback()
            end
        end, {"i", "s"}),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            else
                fallback()
            end
        end, {"i", "s"})
    }),
    sources = cmp.config.sources({
        {name = 'nvim_lsp'},
        {name = 'luasnip'}, -- For vsnip users.
        {name = "path"}
    }, {
        {name = 'buffer'},
        {name = 'nvim_lsp_signature_help'}
    })
})

-- Set configuration for specific filetype.
cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
        {name = 'cmp_git'} -- You can specify the `cmp_git` source if you were installed it.
    }, {{name = 'buffer'}})
})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({'/', '?'}, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {{name = 'buffer'}}
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({{name = 'path'}}, {{name = 'cmdline'}})
})
```

## File: lua/plugins/lualine.lua
```lua
-- Eviline config for lualine
-- Author: shadmansaleh
-- Credit: glepnir
local lualine = require('lualine')

-- Color table for highlights
-- stylua: ignore
local colors = {
  bg       = '#202328',
  fg       = '#bbc2cf',
  yellow   = '#ECBE7B',
  cyan     = '#008080',
  darkblue = '#081633',
  green    = '#98be65',
  orange   = '#FF8800',
  violet   = '#a9a1e1',
  magenta  = '#c678dd',
  blue     = '#51afef',
  red      = '#ec5f67',
}

local conditions = {
  buffer_not_empty = function()
    return vim.fn.empty(vim.fn.expand('%:t')) ~= 1
  end,
  hide_in_width = function()
    return vim.fn.winwidth(0) > 80
  end,
  check_git_workspace = function()
    local filepath = vim.fn.expand('%:p:h')
    local gitdir = vim.fn.finddir('.git', filepath .. ';')
    return gitdir and #gitdir > 0 and #gitdir < #filepath
  end,
}

-- Config
local config = {
  options = {
    -- Disable sections and component separators
    component_separators = '',
    section_separators = '',
    theme = {
      -- We are going to use lualine_c an lualine_x as left and
      -- right section. Both are highlighted by c theme .  So we
      -- are just setting default looks o statusline
      normal = { c = { fg = colors.fg, bg = colors.bg } },
      inactive = { c = { fg = colors.fg, bg = colors.bg } },
    },
  },
  sections = {
    -- these are to remove the defaults
    lualine_a = {},
    lualine_b = {},
    lualine_y = {},
    lualine_z = {},
    -- These will be filled later
    lualine_c = {},
    lualine_x = {},
  },
  inactive_sections = {
    -- these are to remove the defaults
    lualine_a = {},
    lualine_b = {},
    lualine_y = {},
    lualine_z = {},
    lualine_c = {},
    lualine_x = {},
  },
}

-- Inserts a component in lualine_c at left section
local function ins_left(component)
  table.insert(config.sections.lualine_c, component)
end

-- Inserts a component in lualine_x at right section
local function ins_right(component)
  table.insert(config.sections.lualine_x, component)
end

ins_left {
  function()
    return '▊'
  end,
  color = { fg = colors.blue }, -- Sets highlighting of component
  padding = { left = 0, right = 1 }, -- We don't need space before this
}

ins_left {
  -- mode component
  function()
    return ''
  end,
  color = function()
    -- auto change color according to neovims mode
    local mode_color = {
      n = colors.red,
      i = colors.green,
      v = colors.blue,
      [''] = colors.blue,
      V = colors.blue,
      c = colors.magenta,
      no = colors.red,
      s = colors.orange,
      S = colors.orange,
      [''] = colors.orange,
      ic = colors.yellow,
      R = colors.violet,
      Rv = colors.violet,
      cv = colors.red,
      ce = colors.red,
      r = colors.cyan,
      rm = colors.cyan,
      ['r?'] = colors.cyan,
      ['!'] = colors.red,
      t = colors.red,
    }
    return { fg = mode_color[vim.fn.mode()] }
  end,
  padding = { right = 1 },
}

ins_left {
  -- filesize component
  'filesize',
  cond = conditions.buffer_not_empty,
}

ins_left {
  'filename',
  cond = conditions.buffer_not_empty,
  color = { fg = colors.magenta, gui = 'bold' },
}

ins_left { 'location' }

ins_left { 'progress', color = { fg = colors.fg, gui = 'bold' } }

ins_left {
  'diagnostics',
  sources = { 'nvim_diagnostic' },
  symbols = { error = ' ', warn = ' ', info = ' ' },
  diagnostics_color = {
    color_error = { fg = colors.red },
    color_warn = { fg = colors.yellow },
    color_info = { fg = colors.cyan },
  },
}

-- Insert mid section. You can make any number of sections in neovim :)
-- for lualine it's any number greater then 2
ins_left {
  function()
    return '%='
  end,
}

ins_left {
  -- Lsp server name .
  function()
    local msg = 'No Active Lsp'
    local buf_ft = vim.api.nvim_buf_get_option(0, 'filetype')
    local clients = vim.lsp.get_clients()
    if next(clients) == nil then
      return msg
    end
    for _, client in ipairs(clients) do
      local filetypes = client.config.filetypes
      if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
        return client.name
      end
    end
    return msg
  end,
  icon = ' LSP:',
  color = { fg = '#ffffff', gui = 'bold' },
}

-- Add components to right sections
ins_right {
  'o:encoding', -- option component same as &encoding in viml
  fmt = string.upper, -- I'm not sure why it's upper case either ;)
  cond = conditions.hide_in_width,
  color = { fg = colors.green, gui = 'bold' },
}

ins_right {
  'fileformat',
  fmt = string.upper,
  icons_enabled = false, -- I think icons are cool but Eviline doesn't have them. sigh
  color = { fg = colors.green, gui = 'bold' },
}

ins_right {
  'branch',
  icon = '',
  color = { fg = colors.violet, gui = 'bold' },
}

ins_right {
  'diff',
  -- Is it me or the symbol for modified us really weird
  symbols = { added = ' ', modified = '󰝤 ', removed = ' ' },
  diff_color = {
    added = { fg = colors.green },
    modified = { fg = colors.orange },
    removed = { fg = colors.red },
  },
  cond = conditions.hide_in_width,
}

ins_right {
  function()
    return '▊'
  end,
  color = { fg = colors.blue },
  padding = { left = 1 },
}

-- Now don't forget to initialize lualine
lualine.setup(config)
```

## File: lua/plugins/mason-lspconfig.lua
```lua
require('mason-lspconfig').setup({
    ensure_installed = {
        'pyright',
        'rust_analyzer',
        'lua_ls'
    },
    handlers = {
        -- Explicit handler for pyright
        ["pyright"] = function()
            local lspconfig = require('lspconfig')
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            lspconfig.pyright.setup({
                capabilities = capabilities,
                filetypes = { "python" },
            })
        end,

        -- ["nil_ls"] = function()
        --     local lspconfig = require('lspconfig')
        --     local capabilities = require('cmp_nvim_lsp').default_capabilities()
        --     lspconfig.nil_ls.setup({
        --         capabilities = capabilities,
        --         -- formatting не указываем намеренно
        --     })
        -- end,

        ["rust_analyzer"] = function()
            local lspconfig = require('lspconfig')
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            lspconfig.rust_analyzer.setup({
                capabilities = capabilities,
            })
        end,

        -- Generic handler for other servers
        function(server_name)
            local lspconfig = require('lspconfig')
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            lspconfig[server_name].setup({
                capabilities = capabilities,
            })
        end,

        ["lua_ls"] = function()
            local lspconfig = require('lspconfig')
            local capabilities = require('cmp_nvim_lsp').default_capabilities()
            lspconfig.lua_ls.setup({
                capabilities = capabilities,
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" }
                        }
                    }
                }
            })
        end,
    }
})
```

## File: lua/plugins/telescope.lua
```lua
-- Настраиваем комбинации под разные функции
local builtin = require('telescope.builtin')

-- Исправление ошибки ft_to_lang в telescope.nvim
-- nvim-treesitter.parsers.ft_to_lang больше не существует в новых версиях
-- Используем встроенное API Neovim: vim.treesitter.language.get_lang()
local utils = require('telescope.previewers.utils')

local function safe_ts_highlighter(bufnr, ft)
  local lang = vim.treesitter.language.get_lang(ft)
  if not lang or lang == '' then return false end
  
  local has_ts, ts_configs = pcall(require, 'nvim-treesitter.configs')
  if not has_ts then return false end
  
  if not ts_configs.is_enabled('highlight', lang, bufnr) then return false end
  
  local config = ts_configs.get_module('highlight')
  local ok, parser = pcall(vim.treesitter.get_parser, bufnr, lang)
  if not ok then return false end
  
  vim.treesitter.highlighter.new(parser)
  
  local is_table = type(config.additional_vim_regex_highlighting) == 'table'
  if config.additional_vim_regex_highlighting
    and (not is_table or vim.tbl_contains(config.additional_vim_regex_highlighting, lang))
  then
    vim.api.nvim_buf_set_option(bufnr, 'syntax', ft)
  end
  
  return true
end

utils.ts_highlighter = safe_ts_highlighter

require('telescope').setup({
  defaults = {
    preview = {
      treesitter = true -- включаем treesitter preview
    }
  }
})

-- Работа с файлами и буфферами
vim.keymap.set('n', '<leader>ff', builtin.find_files, {})
vim.keymap.set('n', '<leader>ft', builtin.live_grep, {})
vim.keymap.set('n', '<leader>fb', builtin.buffers, {})
vim.keymap.set('n', '<leader>fh', builtin.help_tags, {})

-- Работа с Git
vim.keymap.set('n', '<leader>gb', builtin.git_branches, {})
vim.keymap.set('n', '<leader>gc', builtin.git_commits, {})
vim.keymap.set('n', '<leader>gs', builtin.git_status, {})

-- Выбор цветовой схемы
vim.keymap.set('n', '<leader>cs', builtin.colorscheme, {})
```

## File: lua/plugins/treesitter.lua
```lua
require'nvim-treesitter.configs'.setup {
  ensure_installed = {
	"bash",
	"css",
	"dockerfile",
	"html",
	"javascript",
	"json",
	"json5",
	"lua",
	"nix",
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
}
```

## File: init.lua
```lua
-- Basic
require('core.configs')
require('core.plugins')
require('core.mappings')
require('core.colors')

-- Plugins
require('plugins.nvim-tree')

require('plugins.lsp')
require('plugins.cmp')
require('plugins.mason')
require('plugins.mason-lspconfig')
require('plugins.telescope')
require('plugins.dashboard')
require('plugins.colorizer')
require('plugins.lualine')
require('plugins.cellular')
require('plugins.comment')
require('plugins.bufferline')
require('plugins.todo')
require('plugins.trouble')
require('plugins.toggleterm')
require('plugins.whichkey')
require('plugins.mini')

-- Diagnostic command for LSP
function _G.LspDebugInfo()
  print("Current filetype: " .. vim.bo.filetype)
  local clients = vim.lsp.get_clients()
  if #clients == 0 then
    print("No active LSP clients.")
  else
    print("Active LSP clients:")
    for _, client in ipairs(clients) do
      print("- " .. client.name .. " (id: " .. client.id .. ")")
    end
  end
end

vim.api.nvim_create_user_command('LspDebugInfo', _G.LspDebugInfo, {
  desc = 'Display LSP Debug Information (filetype and active clients)',
})
```

## File: README.md
```markdown
# nvim_config
### my nvim config
```

## File: lua/core/plugins.lua
```lua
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
```

## File: lua/plugins/lsp.lua
```lua
-- Setup language servers.
local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config('nil_ls', {
    cmd = { '/run/current-system/sw/bin/nil' },
    filetypes = { 'nix' },
    root_markers = { 'flake.nix', '.git' },
    capabilities = capabilities,
})
vim.lsp.enable('nil_ls')
-- lspconfig.nixd.setup({
--     capabilities = capabilities,
-- })


-- local capabilities = vim.lsp.protocol.make_client_capabilities()
-- capabilities.textDocument.completion.completionItem.snippetSupport = true
--
-- lspconfig.emmet_ls.setup({
--     -- on_attach = on_attach,
--     capabilities = capabilities,
--     filetypes = {
--         "css",
--         "html",
--         "javascript",
--         "scss",
--         "vue"
--     },
--     cmd = {"emmet-ls", "--stdio"},
--     init_options = {
--       html = {
--         options = {
--           -- For possible options, see: https://github.com/emmetio/emmet/blob/master/src/config.ts#L79-L267
--           ["bem.enabled"] = true,
--         },
--       },
--     }
-- })

-- lspconfig.emmet_language_server.setup({
--   filetypes = {
--       "css",
--       "eruby",
--       "html",
--       "javascript",
--       "javascriptreact",
--       "less",
--       "sass",
--       "scss",
--       "vue",
--       "pug",
--       "typescriptreact"
--   },
--   cmd = {"emmet-language-server", "--stdio"},
--   -- Read more about this options in the [vscode docs](https://code.visualstudio.com/docs/editor/emmet#_emmet-configuration).
--   -- **Note:** only the options listed in the table are supported.
--   init_options = {
--     ---@type table<string, string>
--     includeLanguages = {},
--     --- @type string[]
--     excludeLanguages = {},
--     --- @type string[]
--     extensionsPath = {},
--     --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/preferences/)
--     preferences = {},
--     --- @type boolean Defaults to `true`
--     showAbbreviationSuggestions = true,
--     --- @type "always" | "never" Defaults to `"always"`
--     showExpandedAbbreviation = "always",
--     --- @type boolean Defaults to `false`
--     showSuggestionsAsSnippets = true,
--     --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/syntax-profiles/)
--     syntaxProfiles = {},
--     --- @type table<string, string> [Emmet Docs](https://docs.emmet.io/customization/snippets/#variables)
--     variables = {},
--   },
-- })



-- Setup Ruff Linter
-- lspconfig.ruff.setup {
--   init_options = {
--     settings = {
--       -- Any extra CLI arguments for `ruff` go here.
--       args = {
-- 		"--select=E,F,UP,N,I,ASYNC,S,PTH",
-- 		"--line-length=79",
-- 		"--respect-gitignore",  -- Исключать из сканирования файлы в .gitignore
--       	"--target-version=py311"
--       },
--     }
--   }
-- }

-- Global mappings.
-- See `:help vim.diagnostic.*` for documentation on any of the below functions
vim.keymap.set('n', '<space>e', vim.diagnostic.open_float)
vim.keymap.set('n', '<C-[>', vim.diagnostic.goto_prev)
-- vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist)
vim.keymap.set('n', '<C-]>', vim.diagnostic.goto_next)

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)
        -- Enable completion triggered by <c-x><c-o>
        vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf }
        vim.keymap.set('n', '<C-d>', vim.lsp.buf.declaration, opts)
        vim.keymap.set('n', '<C-l>', vim.lsp.buf.definition, opts)
        vim.keymap.set('n', '<C-f>', vim.lsp.buf.hover, opts)
        vim.keymap.set('n', 'i', vim.lsp.buf.implementation, opts)
        vim.keymap.set('n', '<C-r>', vim.lsp.buf.signature_help, opts)

        -- vim.keymap.set('n', '<space>wa', vim.lsp.buf.add_workspace_folder, opts)
        -- vim.keymap.set('n', '<space>wr', vim.lsp.buf.remove_workspace_folder, opts)
        -- vim.keymap.set('n', '<space>wl', function()
        --   print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
        -- end, opts)

        -- TODO: Используется повторно, необходимо вырезать в след.версии
        -- vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, opts)
        vim.keymap.set({ 'n', 'v' }, '<space>r', vim.lsp.buf.code_action, opts)
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
        vim.keymap.set('n', '<space>f', function()
            vim.lsp.buf.format { async = true }
        end, opts)
    end,
})
```

## File: lua/core/configs.lua
```lua
-- Basic Settings
vim.cmd("filetype plugin indent on")
vim.g.formatoptions = "qrn1"
vim.opt.showmode = false
vim.opt.updatetime = 100
vim.wo.signcolumn = "yes"
vim.opt.wrap = false
vim.wo.linebreak = true
vim.opt.virtualedit = "block"
vim.opt.undofile = true
vim.opt.shell = "/run/current-system/sw/bin/fish" -- Shell по умолчанию
vim.opt.swapfile = false                          -- Отключить swap файлы nvim
vim.opt.encoding = "utf-8"                        -- Кодировка utf-8
vim.opt.cursorline = true                         -- Выделять активную строку где находится курсор
vim.opt.fileformat = "unix"

-- Nvim-Tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true

-- Scroll
vim.opt.so = 30 -- При скролле курсор всегда по центру

-- Search
vim.opt.ignorecase = true -- Игнорировать регистр при поиске
vim.opt.smartcase = true  -- Не игнорирует регистр если в паттерне есть большие буквы
vim.opt.hlsearch = true   -- Подсвечивает найденный паттерн
vim.opt.incsearch = true  -- Интерактивный поиск

-- Mouse
vim.opt.mouse = "a" -- Возможность использовать мышку
vim.opt.mousefocus = true

-- Line Numbers
vim.opt.number = true          -- Показывает номера строк
vim.opt.relativenumber = false -- Показывает расстояние к нужной строке относительно нашей позиции
vim.wo.number = true           -- Показывает номера строк
vim.wo.relativenumber = false  -- Показывает расстояние к нужной строке относительно нашей позиции

-- Splits
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Clipboard
vim.opt.clipboard = "unnamedplus" -- Разрешить общий буфер обмена

-- Shorter messages
vim.opt.shortmess:append("c")

-- Indent Settings
vim.opt.expandtab = true -- Превратить все tab в пробелы
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true -- Копировать отступ на новой строке
vim.opt.cindent = true     -- Автоотступы
vim.opt.smarttab = true    -- Tab перед строкой вставит shiftwidht количество табов

-- Функция для добавления '# type: ignore' в конец текущей строки
local function add_type_ignore()
    local lang = 'py'
    local line = vim.api.nvim_get_current_line()
    local new_line = line .. ' # type: ignore'
    vim.api.nvim_set_current_line(new_line)
end

-- Создаем пользовательскую команду ':Tyig'
vim.api.nvim_create_user_command('Tyig', add_type_ignore, {})

-- vim.api.nvim_create_autocmd({"BufWritePre"}, {
--     pattern = "*.ts",
--     command = [[ !tsc %]]
-- })

-- vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
--     pattern = "*.dy",
--     command = "set filetype=python",
-- })

-- vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
--     pattern = "*.py",
--     command = "set filetype=python",
-- })

-- Fillchars
vim.opt.fillchars = {
    vert = "│",
    fold = "⠀",
    eob = " ", -- suppress ~ at EndOfBuffer
    -- diff = "⣿", -- alternatives = ⣿ ░ ─ ╱
    msgsep = "‾",
    foldopen = "▾",
    foldsep = "│",
    foldclose = "▸"
}

vim.cmd([[highlight clear LineNr]])
vim.cmd([[highlight clear SignColumn]])

-- LSP настройка для Nix (nixd)
vim.api.nvim_create_autocmd('FileType', {
    pattern = 'nix',
    callback = function()
        vim.opt_local.tabstop = 2
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
    end,
})
```
