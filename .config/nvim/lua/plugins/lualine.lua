return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    sections = {
      lualine_a = {
        {
          "filename",
          path = 1,
        },
      },
      lualine_c = {},
    },
  },
}
