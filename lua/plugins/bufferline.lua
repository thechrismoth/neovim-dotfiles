return {
  "akinsho/bufferline.nvim",
  version = "*",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    require("bufferline").setup({
      options = {
        -- Закрывать буферы с помощью средней кнопки мыши
        close_command = function(bufnum)
          require("bufdelete").bufdelete(bufnum, false)
        end,
        -- Закрывать буферы по правому клику
        right_mouse_command = function(bufnum)
          require("bufdelete").bufdelete(bufnum, false)
        end,
        -- Показывать только буферы открытые в текущей табе
        show_tab_indicators = true,
        -- Всегда показывать вкладку закрытия
        always_show_bufferline = true,
      }
    })
  end,
}
