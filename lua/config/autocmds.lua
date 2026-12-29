vim.schedule(function()
  vim.api.nvim_set_hl(0, "SnacksIndent", { fg = "#585b70", bg = "none" })
end)

vim.api.nvim_create_autocmd("BufEnter", {
  pattern = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
  callback = function()
    vim.cmd("silent! doautocmd BufRead " .. vim.fn.expand("%"))
  end,
})
