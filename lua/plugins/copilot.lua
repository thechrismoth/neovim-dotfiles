return {
  "zbirenbaum/copilot.lua",
  enabled = false,
  cmd = "Copilot",
  event = "InsertEnter",
  config = function()
    require("copilot").setup({
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = "<C-J>",
          accept_word = false,
          accept_line = false,
          next = "<C-L>",
          prev = "<C-H>",
          dismiss = "<C-K>",
        },
      },
      panel = { enabled = false },
    })
  end,
}
