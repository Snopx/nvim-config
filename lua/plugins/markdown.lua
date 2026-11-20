---@type LazySpec
return {
  "OXY2DEV/markview.nvim",
  lazy = false,
  keys = {
    { "<leader>mp", "<cmd>Markview splitToggle<cr>", ft = "markdown", desc = "Markdown split preview" },
  },
}
