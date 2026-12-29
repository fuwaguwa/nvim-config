return {
  {
    "folke/snacks.nvim",
    opts = {
      profiler = {
        enabled = false,
      },
      dashboard = {
        sections = {
          { section = "keys", gap = 1, padding = 1 },
          { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
          { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
          {
            pane = 2,
            icon = " ",
            title = "Git Status",
            section = "terminal",
            enabled = function()
              return Snacks.git.get_root() ~= nil
            end,
            cmd = "git status --short --branch --renames",
            height = 5,
            padding = 1,
            ttl = 5 * 60,
            indent = 3,
          },
          { section = "startup" },
        },
      },
      terminal = {
        enabled = false,
        shell = "/usr/bin/fish",
      },
      indent = {
        hl = {
          "SnacksIndent1",
        },
        char = ".",
      },
      scroll = {
        enabled = true,
      },
      explorer = {
        replace_netrw = true,
      },
      picker = {
        actions = {
          delete_projects = function(picker, _)
            Snacks.picker.actions.close(picker)
            local items = picker:selected({ fallback = true })
            vim.defer_fn(function()
              vim.cmd("edit " .. vim.fn.stdpath("state") .. "/shada/main.shada")
              for _, item in ipairs(items) do
                local regex = "^\\S\\(\\n\\s\\|[^\\n]\\)\\{-}"
                  .. vim.fn.escape(item.file, "/\\")
                  .. "\\_.\\{-}\\n*\\ze\\(^\\S\\|\\%$\\)"
                vim.cmd("%s/" .. regex .. "//g")
              end
              vim.cmd("write!")
              vim.cmd("rshada!")
              vim.cmd("bwipeout!")
              vim.notify("Deleted " .. #items .. " project(s)", vim.log.levels.INFO)
              Snacks.picker.projects()
            end, 100)
          end,
        },
        sources = {
          explorer = {
            hidden = false,
            ignored = false,
            auto_close = true,
            jump = { close = true },
            layout = {
              preset = "vertical",
              backdrop = false,
            },
          },
          files = {
            hidden = true,
            ignored = true,
            exclude = { "**/target/**", "**/.git/**", "**/node_modules/**" },
          },
          grep = {
            exclude = { "**/target/**", "**/.git/**", "**/node_modules/**" },
          },
          projects = {
            win = {
              input = {
                keys = {
                  ["<C-x>"] = { "delete_projects", mode = { "n", "i" } },
                },
              },
            },
          },
        },
      },
    },
  },
}
