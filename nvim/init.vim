call plug#begin()

" Lsp, Syntax Highlighting
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'neovim/nvim-lspconfig'

" Autocomplete
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'hrsh7th/nvim-cmp'

" Debugger 
Plug 'mfussenegger/nvim-dap'
Plug 'nvim-neotest/nvim-nio'
Plug 'rcarriga/nvim-dap-ui'
Plug 'ChristianChiarulli/neovim-codicons'
Plug 'jay-babu/mason-nvim-dap.nvim'
Plug 'julianolf/nvim-dap-lldb'

" line indent
Plug 'lukas-reineke/indent-blankline.nvim'

" tabs
Plug 'b0o/incline.nvim'

" t r e e
Plug 'nvim-tree/nvim-tree.lua'
Plug 'nvim-tree/nvim-web-devicons'

" Theme
Plug 'loctvl842/monokai-pro.nvim'

call plug#end()

set number
set numberwidth=5
set cmdheight=0
set laststatus=0
lua require('config')
lua require('mapping')
