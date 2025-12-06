return {
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      views = {
        cmdline_popup = {
          position = {
            row = 5,
            col = "50%",
          },
          filter_options = {},
          win_options = {
            winblend = 10,
            winhighlight = {
              Normal = "NoiceCmdlinePopup",
              FloatBorder = "NoiceCmdlinePopupBorder",
            },
          },
        },
      },
    },
    dependencies = {
      "MunifTanjim/nui.nvim",      -- Обязательный dependency для стилей
    }
  }
 }
