return {
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    keys = {
      -- お気に入り登録
      {
        "<leader>ha",
        function()
          require("harpoon"):list():add()
        end,
        desc = "お気に入り登録",
      },

      -- お気に入り一覧
      {
        "<leader>hm",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "お気に入り一覧",
      },

      -- お気に入りから削除
      {
        "<leader>hd",
        function()
          require("harpoon"):list():remove()
        end,
        desc = "お気に入りから削除",
      },

      -- 前のお気に入り
      {
        "<leader>hp",
        function()
          require("harpoon"):list():prev()
        end,
        desc = "前のお気に入り",
      },

      -- 次のお気に入り
      {
        "<leader>hn",
        function()
          require("harpoon"):list():next()
        end,
        desc = "次のお気に入り",
      },

      -- お気に入りの直接呼び出し
      {
        "<leader>h1",
        function()
          require("harpoon"):list():select(1)
        end,
        desc = "お気に入り1",
      },
      {
        "<leader>h2",
        function()
          require("harpoon"):list():select(2)
        end,
        desc = "お気に入り2",
      },
      {
        "<leader>h3",
        function()
          require("harpoon"):list():select(3)
        end,
        desc = "お気に入り3",
      },
      {
        "<leader>h4",
        function()
          require("harpoon"):list():select(4)
        end,
        desc = "お気に入り4",
      },
      {
        "<leader>h5",
        function()
          require("harpoon"):list():select(5)
        end,
        desc = "お気に入り5",
      },
    },

    config = function()
      require("harpoon"):setup({
        settings = {
          save_on_toggle = true,
          sync_on_ui_close = true,
        },
      })
    end,
  },
}
