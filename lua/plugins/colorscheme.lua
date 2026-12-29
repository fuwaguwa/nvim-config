return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    lazy = false,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      float = {
        transparent = true,
      },
      styles = {
        comments = { "italic" },
      },
      lsp_styles = {
        inlay_hints = {
          background = false,
        },
      },
      integrations = {
        indent_blankline = {
          enabled = true,
          colored_indent_levels = false,
        },
        mini = { enabled = true },
        telescope = { enabled = true },
        native_lsp = { enabled = true },
      },
      custom_highlights = function(_)
        return {
          FloatBorder = { fg = "#a6adc8" },
          LineNr = { fg = "#a6adc8", bg = "none" },
          CursorLineNr = { fg = "#f5c2e7", bold = true, bg = "none" },
          Comment = { fg = "#9399b2", italic = true },
          LspInlayHint = { fg = "#7f849c", bg = "none", italic = true },
          IblIndent = { fg = "#a6adc8" },
          IblScope = { fg = "#a6adc8" },
          SnacksIndent = { fg = "#6c7086", bg = "none" },
          SnacksIndentScope = { fg = "#a6adc8", bg = "none" },
          CursorLine = { bg = "none" },
          SignColumn = { bg = "none" },
          StatusLine = { bg = "none" },
          StatusLineNC = { bg = "none" },
          WinBar = { bg = "none" },
          WinBarNC = { bg = "none" },
          TabLine = { bg = "none" },
          TabLineFill = { bg = "none" },
          BlinkCmpMenu = { bg = "none" },
          BlinkCmpMenuBorder = { fg = "#585b70", bg = "none" },
          BlinkCmpDoc = { bg = "none" },
          BlinkCmpDocBorder = { fg = "#585b70", bg = "none" },
          BlinkCmpMenuSelection = { bg = "#313244", fg = "none" },
          BlinkCmpLabel = { fg = "#cdd6f4" },
          BlinkCmpLabelMatch = { fg = "#cba6f7", bold = true },
          BlinkCmpKind = { fg = "#89b4fa" },
          BlinkCmpSource = { fg = "#585b70" },
        }
      end,
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")

      vim.schedule(function()
        local groups = {
          "lualine_a_normal",
          "lualine_b_normal",
          "lualine_c_normal",
          "lualine_a_insert",
          "lualine_b_insert",
          "lualine_c_insert",
          "lualine_a_visual",
          "lualine_b_visual",
          "lualine_c_visual",
          "lualine_a_replace",
          "lualine_b_replace",
          "lualine_c_replace",
          "lualine_a_command",
          "lualine_b_command",
          "lualine_c_command",
          "lualine_a_terminal",
          "lualine_b_terminal",
          "lualine_c_terminal",
          "lualine_a_inactive",
          "lualine_b_inactive",
          "lualine_c_inactive",
        }
        for _, group in ipairs(groups) do
          vim.api.nvim_set_hl(0, group, { bg = "none" })
        end
      end)
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
