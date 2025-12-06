return {
  lazy = false,
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "craftzdog/solarized-osaka.nvim",
  },
  config = function()
    require("lualine").setup({
      options = {
        icons_enabled = true,
        theme = 'solarized-osaka'
      },
      sections = {
        lualine_a = {'mode'},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {
          'encoding', 
          'fileformat', 
          'filetype',
          {
            function()
              local clients = vim.lsp.get_active_clients()
              if #clients > 0 then
                return " " .. clients[1].name  -- иконка + имя LSP
              end
              return ""
            end,
            --icon = '',
            color = { fg = '#ffffff' },
          }
        },
        lualine_y = {'progress'},
        lualine_z = {'location'}
      },
    })
  end,
}
