return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    cmd = {
      "NvimTreeOpen",
      "NvimTreeToggle",
      "NvimTreeFindFile",
    },
    keys = {
      {
        "<C-n>",
        "<cmd>NvimTreeToggle<CR>",
        desc = "ファイルツリーの表示切替",
      },
      {
        "<leader>e",
        "<cmd>NvimTreeFindFile<CR>",
        desc = "現在のファイルをツリーで表示",
      },
    },
    opts = {
      view = {
        width = 23,
        side = "left",
        number = true,
        relativenumber = true,
      },
      renderer = {
        group_empty = true,
      },
      update_focused_file = {
        enable = true,
      },
      git = {
        enable = true,
      },
      diagnostics = {
        enable = true,
      },
      filters = {
        dotfiles = false,
        git_ignored = false,
      },
    },
  },
}
