---@type LazySpec
return {
  {
    "akinsho/toggleterm.nvim",
    opts = {
      direction = "float",
    },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      window = {
        mappings = {
          ["<NL>"] = "open",
          ["<kEnter>"] = "open",
        },
      },
    },
  },
}
