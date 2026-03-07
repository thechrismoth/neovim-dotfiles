---@type vim.lsp.Config
return {
  cmd = { 'rust-analyzer' },
  filetypes = { 'rust' },
  root_markers = {
    'Cargo.toml',
    '.git',
  },
  settings = {
    ['rust-analyzer'] = {
      -- Включить проверку в реальном времени
      checkOnSave = {
        command = "clippy", -- или "check" для обычной проверки
        extraArgs = { "--no-deps" },
        enable = true,
      },
      -- Дополнительные настройки для лучшего отклика
      diagnostics = {
        enable = true,
        enableExperimental = true,
      },
    }
  },
  -- Включить автоматический запуск
  init_options = {
    diagnostic = {
      enable = true,
    }
  },
  -- Автоматически запускать LSP при открытии файла
  autostart = true,
}
