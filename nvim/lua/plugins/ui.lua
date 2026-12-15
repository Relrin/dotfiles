local colors = {
  red = "#ec5f67",
  orange = "#ff8800",
  green = "#98be65",
}

return {
  -- keep the stock cmdline, messages and popupmenu
  { "folke/noice.nvim", enabled = false },

  -- no start screen and no notification popups
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = { enabled = false },
      notifier = { enabled = false },
    },
  },

  -- statusline: git branch + diff stats on the left, file encoding on the right
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      opts.sections.lualine_b = {
        { "branch", icon = "\u{f47f}" },
        {
          "diff",
          colored = true,
          symbols = { added = "+", modified = "~", removed = "-" },
          diff_color = {
            added = { fg = colors.green },
            modified = { fg = colors.orange },
            removed = { fg = colors.red },
          },
        },
      }

      -- the diff stats are shown next to the branch, drop LazyVim's copy on the right side
      opts.sections.lualine_x = vim.tbl_filter(function(component)
        return not (type(component) == "table" and component[1] == "diff")
      end, opts.sections.lualine_x)
      table.insert(opts.sections.lualine_x, 1, "encoding")
    end,
  },
}
