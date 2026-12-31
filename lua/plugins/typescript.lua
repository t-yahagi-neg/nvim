return {
  {
    "neovim/nvim-lspconfig",

    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TypeScriptLsp", {
          clear = true,
        }),

        pattern = {
          "typescript",
          "typescriptreact",
          "javascript",
          "javascriptreact",
        },

        callback = function(args)
          local root = vim.fs.root(args.buf, {
            "package.json",
            "tsconfig.json",
            "jsconfig.json",
            ".git",
          })

          if not root then
            return
          end

          local tsc = root .. "/node_modules/.bin/tsc"

          if vim.fn.executable(tsc) ~= 1 then
            return
          end

          vim.lsp.start({
            name = "tsc",

            cmd = {
              tsc,
              "--lsp",
              "--stdio",
            },

            root_dir = root,

            capabilities = require("blink.cmp")
              .get_lsp_capabilities(),

            on_attach = function(_, bufnr)
              local map = vim.keymap.set

              -- 定義元へジャンプ
              map("n", "gd", vim.lsp.buf.definition, {
                buffer = bufnr,
                desc = "定義元へジャンプ",
              })

              -- 型定義へジャンプ
              map("n", "gD", vim.lsp.buf.type_definition, {
                buffer = bufnr,
                desc = "型定義へジャンプ",
              })

              -- 型や関数の説明表示
              map("n", "K", vim.lsp.buf.hover, {
                buffer = bufnr,
                desc = "型・関数情報を表示",
              })

              -- 名前変更
              map("n", "<leader>lr", vim.lsp.buf.rename, {
                buffer = bufnr,
                desc = "名前を一括変更",
              })

              -- コードアクション
              map("n", "<leader>la", vim.lsp.buf.code_action, {
                buffer = bufnr,
                desc = "コードアクション",
              })

              -- 参照箇所一覧
              map("n", "<leader>lf", vim.lsp.buf.references, {
                buffer = bufnr,
                desc = "参照箇所一覧",
              })

              -- エラー詳細
              map("n", "<leader>ld", vim.diagnostic.open_float, {
                buffer = bufnr,
                desc = "エラー詳細表示",
              })
            end,
          }, {
            bufnr = args.buf,
          })
        end,
      })
    end,
  },
}
