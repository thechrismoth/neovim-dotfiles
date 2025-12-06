return {
  "MeanderingProgrammer/markdown.nvim",
  name = "render-markdown",
  ft = "markdown",
  config = function()
    require("render-markdown").setup({})
  end,
  keys = {
    { "<Leader>md", "<CMD>RenderMarkdown toggle<CR>", mode = { "n" }, desc = "markdown toggle preview" },
  },
}
