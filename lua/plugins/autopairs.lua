return {
  "windwp/nvim-autopairs",
  event = "InsertEnter",
  -- dependencies можно оставить или убрать, т.к. treesitter уже загружен
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  config = function()
    require("nvim-autopairs").setup({
      check_ts = true,
      disable_filetype = { "TelescopePrompt", "spectre_panel" },
      ts_config = {
        python = { "string" },
        lua = { "string" },
      }
    })
  end
}
