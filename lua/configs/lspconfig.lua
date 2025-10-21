local on_attach = require("nvchad.configs.lspconfig").on_attach
local capabilities = require("nvchad.configs.lspconfig").capabilities

local lspconfig = require "lspconfig"

-- Серверы для настройки
local servers = { "html", "cssls", "pyright", "lua_ls", "gopls" } 

for _, lsp in ipairs(servers) do
  lspconfig[lsp].setup {
    on_attach = on_attach,
    capabilities = capabilities,
  }
end

-- Специальные настройки для Pyright
lspconfig.pyright.setup {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
      },
    },
  },
}

-- Специальные настройки для Lua LSP
lspconfig.lua_ls.setup {
  on_attach = on_attach,
  capabilities = capabilities,
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",  -- Используем LuaJIT (актуально для Neovim)
      },
      workspace = {
        -- Делаем LSP aware о runtime-библиотеках Neovim
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,  -- Отключаем предупреждения о сторонних файлах
      },
      diagnostics = {
        globals = { "vim" },  -- Игнорируем undefined global 'vim' (т.к. в Neovim он есть)
      },
      telemetry = { enable = false },  -- Отключаем телеметрию
    },
  },
}

-- Специальные настройки для gopls (Go LSP)
local gopls_on_attach = function(client, bufnr)
  -- Вызываем оригинальный on_attach
  on_attach(client, bufnr)
  
  -- Добавляем Go-специфичные настройки
  vim.api.nvim_create_autocmd("BufWritePre", {
    buffer = bufnr,
    callback = function()
      vim.lsp.buf.format({ async = false })
    end,
  })
end

lspconfig.gopls.setup {
  on_attach = gopls_on_attach,
  capabilities = capabilities,
  settings = {
    gopls = {
      analyses = {
        unusedparams = true,
        shadow = true,
        unusedwrite = true,
      },
      staticcheck = true,
      gofumpt = true,
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
}

vim.diagnostic.config({
  virtual_text = {
    prefix = "●",
    spacing = 4,
  },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Дополнительные настройки для Go (опционально)
vim.api.nvim_create_autocmd("FileType", {
  pattern = "go",
  callback = function()
    -- Установка табуляции в 4 пробела (стандарт для Go)
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = false  -- Go использует табы, а не пробелы

    -- Ключевые mapping'и для Go
    vim.keymap.set("n", "<leader>gr", "<cmd>GoRun<CR>", { buffer = true, desc = "Go Run" })
    vim.keymap.set("n", "<leader>gt", "<cmd>GoTest<CR>", { buffer = true, desc = "Go Test" })
    vim.keymap.set("n", "<leader>gi", "<cmd>GoImport<CR>", { buffer = true, desc = "Go Import" })
  end,
})
