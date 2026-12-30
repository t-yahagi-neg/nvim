return {
  {
    "nvim-telescope/telescope.nvim",
    version = "0.1.8",

    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
    },

    cmd = "Telescope",

    keys = {
      {
        "<leader>ff",
        "<cmd>Telescope find_files<CR>",
        desc = "ファイル検索",
      },
      {
        "<leader>fg",
        "<cmd>Telescope live_grep<CR>",
        desc = "全文検索",
      },
      {
        "<leader>fb",
        "<cmd>Telescope buffers<CR>",
        desc = "バッファ一覧",
      },
      {
        "<leader>fr",
        "<cmd>Telescope oldfiles<CR>",
        desc = "最近開いたファイル",
      },
      {
        "<leader>fh",
        "<cmd>Telescope help_tags<CR>",
        desc = "ヘルプ検索",
      },
      {
        "<leader>fw",
        "<cmd>Telescope grep_string<CR>",
        desc = "カーソル位置の単語を検索",
      },
      {
        "<leader>fk",
        "<cmd>Telescope keymaps<CR>",
        desc = "キーバインド検索",
      },
      {
        "<leader>fc",
        "<cmd>Telescope commands<CR>",
        desc = "コマンド検索",
      },
      {
        "<leader>fy",
        "<cmd>Telescope registers<CR>",
        desc = "レジスタ一覧",
      },
    },

    opts = {
      defaults = {
        layout_strategy = "horizontal",
        sorting_strategy = "ascending",

        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
          width = 0.90,
          height = 0.85,
        },

        file_ignore_patterns = {
          "node_modules/",
          "%.git/",
          "__pycache__/",
          "%.venv/",
        },
      },

      pickers = {
        find_files = {
          hidden = true,
        },
      },
    },
  },
}
