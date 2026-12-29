return {
  "kylechui/nvim-surround",
  version = "*",
  event = "VeryLazy",
  init = function()
    vim.g.nvim_surround_no_mappings = true
  end,
  config = function()
    require("nvim-surround").setup()

    local map = vim.keymap.set
    map("n", "gys",     "<Plug>(nvim-surround-normal)")
    map("n", "gyss",    "<Plug>(nvim-surround-normal-cur)")
    map("n", "gyS",     "<Plug>(nvim-surround-normal-line)")
    map("n", "gySS",    "<Plug>(nvim-surround-normal-cur-line)")
    map("x", "gS",      "<Plug>(nvim-surround-visual)")
    map("x", "ggS",     "<Plug>(nvim-surround-visual-line)")
    map("n", "gds",     "<Plug>(nvim-surround-delete)")
    map("n", "gcs",     "<Plug>(nvim-surround-change)")
    map("n", "gcS",     "<Plug>(nvim-surround-change-line)")
  end,
}
