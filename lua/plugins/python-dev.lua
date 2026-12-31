-- Neovim 0.11.4 + lazy.nvim
-- 初回は :MasonInstall pyright の完了後に Neovim を再起動する。
return {
  {
    "mason-org/mason.nvim",
    version = "^2",
    lazy = false,
    opts = {},
  },
  {
    "saghen/blink.cmp",
    version = "1.7.0",
    lazy = false,
    opts = {
      enabled = function()
        local filetypes = {
          python = true,
          typescript = true,
          typescriptreact = true,
          javascript = true,
          javascriptreact = true,
        }

        return filetypes[vim.bo.filetype] == true
          and vim.bo.buftype == ""
      end,
      cmdline = { enabled = false },
      fuzzy = { implementation = "lua" },
      keymap = {
        preset = "none",
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
        ["<C-e>"] = { "hide", "fallback" },
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      },
      completion = {
        list = { selection = { preselect = false, auto_insert = false } },
        documentation = { auto_show = true, auto_show_delay_ms = 300 },
      },
      signature = { enabled = true },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    version = "2.5.0",
    lazy = false,
    dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
    config = function()
      vim.lsp.config("pyright", {
        settings = {
          python = {
            analysis = {
              typeCheckingMode = "basic",
            },
          },
        },
      })

      vim.lsp.config("ruff", {
        on_attach = function(client)
          client.server_capabilities.hoverProvider = false
        end,
      })

      vim.lsp.enable({ "pyright", "ruff" })
      if vim.fn.executable("pyright-langserver") == 1 then
        vim.lsp.enable("pyright")
      else
        vim.notify("Pyright未検出。:MasonInstall pyright 完了後にNeovimを再起動してください。")
      end
    end,
  },
}
