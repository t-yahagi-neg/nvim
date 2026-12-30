return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,

    opts = {
      flavour = "macchiato",
      transparent_background = false,

      integrations = {
        nvimtree = true,
        cmp = true,
      },

      custom_highlights = function(colors)
        return {
          LineNr = { fg = colors.overlay2 },
          LineNrAbove = { fg = colors.overlay2 },
          LineNrBelow = { fg = colors.overlay2 },
          CursorLineNr = { fg = colors.peach, bold = true },

          -- カーソル行・列の背景色
          -- CursorLine = { bg = colors.overlay0 },
          CursorColumn = { link = "CursorLine" },

          IblIndent = { fg = colors.surface1 },
          IblScope = { fg = colors.lavender },
        }
      end,
    },

    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin")
    end,
  },
}
