return {
  {
    "stevearc/conform.nvim",

    event = { "BufWritePre" },

    cmd = { "ConformInfo" },

    keys = {
      {
        "<leader>fm",

        function()
          require("conform").format({
            async = true,
            lsp_format = "never",
          })
        end,

        desc = "コード整形",
      },
    },

    opts = {
      formatters_by_ft = {
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        javascript = { "prettier" },
        javascriptreact = { "prettier" },
      },

      format_on_save = function(bufnr)
        local filetypes = {
          typescript = true,
          typescriptreact = true,
          javascript = true,
          javascriptreact = true,
        }

        if not filetypes[vim.bo[bufnr].filetype] then
          return
        end

        return {
          timeout_ms = 2000,
          lsp_format = "never",
        }
      end,
    },
  },
}
