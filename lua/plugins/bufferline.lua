return {
  "akinsho/bufferline.nvim",
  opts = {
    options = {
      close_command = false,
      right_mouse_command = false,
      left_mouse_command = "buffer %d",
      indicator = {
        style = "none",
      },
      show_buffer_close_icons = false,
      show_close_icon = false,
      show_tab_indicators = false,
      separator_style = { "", "" },
      always_show_bufferline = true,
      offsets = {
        {
          filetype = "neo-tree",
          text = "",
          padding = 1,
        },
      },
    },
    highlights = {
      buffer_selected = {
        fg = "#cba6f7",
        bold = true,
        italic = false,
      },
      buffer_visible = {
        fg = "#585b70",
      },
      buffer = {
        fg = "#585b70",
      },
      modified_selected = {
        fg = "#cba6f7",
      },
      modified = {
        fg = "#585b70",
      },
      fill = {
        bg = "none",
      },
      background = {
        bg = "none",
      },
      tab_selected = {
        bg = "none",
      },
      tab = {
        bg = "none",
      },
      separator = {
        bg = "none",
      },
      indicator_selected = {
        bg = "none",
      },
    },
  },
}
