-- Theme

require("monokai-pro").setup({

    -- Color override
    override = function(c)
      return {
        IndentBlanklineChar = { fg = c.base.dimmed4 },
      }
    end,
    overridePalette = function(filter)
      return {
        background = "#000000",
	--dark2 = "#161613",
  	--dark1 = "#1d1e19",
	dark2 = "#000000",
	dark1 = "#000000",
	text = "#fdfff1",
  	accent1 = "#f92672",
  	accent2 = "#fd971f",
  	accent3 = "#e6db74",
  	accent4 = "#a6e22e",
  	accent5 = "#66d9ef",
  	accent6 = "#ae81ff",
  	dimmed1 = "#c0c1b5",
  	dimmed2 = "#919288",
  	dimmed3 = "#6e7066",
  	dimmed4 = "#57584f",
  	--dimmed5 = "#3b3c35",
	dimmed5 = "#000000",
      }
    end

})




-- Lsp, syntax 

require("mason").setup({
    ui = {
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        }
    },
	ensure_installed = { "clangd", "codelldb" }
})

require("mason-lspconfig").setup()

local lspconfig = require("lspconfig")

lspconfig.clangd.setup {
	settings = {
		['clangd'] = {},
	},
}

require("nvim-treesitter.configs").setup {

  ensure_installed = { "cpp", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline" },

  sync_install = false,

  auto_install = true,

  highlight = {
    enable = true,
  },
}




-- Auto Completion

local cmp = require'cmp'

cmp.setup({
    
    window = {
      -- completion = cmp.config.window.bordered(),
      -- documentation = cmp.config.window.bordered(),
    },

    mapping = cmp.mapping.preset.insert({
      ['<C-b>'] = cmp.mapping.scroll_docs(-4),
      ['<C-f>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.abort(),
      ['<Tab>'] = cmp.mapping.confirm({ select = true }), -- Accept currently selected item. Set `select` to `false` to only confirm explicitly selected items.
    }),

    sources = cmp.config.sources({

      { name = 'nvim_lsp' , keyword_length = 4 },

    }, {

      { name = 'buffer' },

    })

})

-- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
      { name = 'buffer' }
    }
})

-- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
      { name = 'path' }
    }, {
      { name = 'cmdline' }
    }),
    matching = { disallow_symbol_nonprefix_matching = false }
})

-- lsp

local capabilities = require('cmp_nvim_lsp').default_capabilities()

require('lspconfig')['clangd'].setup {
    capabilities = capabilities
}




-- indentation

--require("ibl").setup()




-- tabs

--require('incline').setup()




-- t r e e

require("nvim-tree").setup()




-- Debugger

require("mason-nvim-dap").setup({
	dependencies = { "williamboman/mason.nvim", "mfussenegger/nvim-dap" },
})

local dap, dapui = require("dap"), require("dapui")
dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
--dap.listeners.before.event_terminated.dapui_config = function()
--  dapui.close()
--end
--dap.listeners.before.event_exited.dapui_config = function()
--  dapui.close()
--end

local cfg = {
   configurations = {
      -- C lang configurations
      c = {
         {
            name = "Launch debugger",
            type = "lldb",
            request = "launch",
            cwd = "${workspaceFolder}",
            program = function()
               -- Build with debug symbols
               local out = vim.fn.system({"make", "debug"})
               -- Check for errors
               if vim.v.shell_error ~= 0 then
                  vim.notify(out, vim.log.levels.ERROR)
                  return nil
               end
               -- Return path to the debuggable program
               return "${workspaceFolder}"
            end,
         },
      },
   },
}

require("dap-lldb").setup(cfg)
dapui.setup( {
    controls = {
      element = "repl",
      enabled = true,
      icons = {
        disconnect = "",
        pause = "",
        play = "",
        run_last = "",
        step_back = "",
        step_into = "",
        step_out = "",
        step_over = "",
        terminate = ""
      }
    },
    element_mappings = {},
    expand_lines = true,
    floating = {
      border = "single",
      mappings = {
        close = { "q", "<Esc>" }
      }
    },
    force_buffers = true,
    icons = {
      collapsed = "",
      current_frame = "",
      expanded = ""
    },
    layouts = { {
        elements = {
		  {
          	id = "scopes",
          	size = 0.25
		  }, {
            id = "breakpoints",
            size = 0.25
          }, {
            id = "stacks",
            size = 0.25
          }, {
          id = "watches",
          size = 0
          }
	    },
        position = "right",
        size = 40
      }, {
        elements = { {
            id = "repl",
            size = 0.5
          }, {
            id = "console",
            size = 0.5
          } },
        position = "bottom",
        size = 10
      } },
    mappings = {
      edit = "e",
      expand = { "<CR>", "<2-LeftMouse>" },
      open = "o",
      remove = "d",
      repl = "r",
      toggle = "t"
    },
    render = {
      indent = 1,
      max_value_lines = 100
    }
  }
)

-- Vim setup

vim.cmd([[colorscheme monokai-pro]])
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

