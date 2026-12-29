return {
  "jvgrootveld/telescope-zoxide",
  dependencies = { "nvim-telescope/telescope.nvim" },
  config = function()
    require("telescope").load_extension("zoxide")
  end,
  keys = {
    { "<leader>fz", "<cmd>Telescope zoxide list<cr>", desc = "Zoxide" },
  },
}
