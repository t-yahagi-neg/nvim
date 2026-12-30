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
        return vim.bo.filetype == "python" and vim.bo.buftype == ""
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
      sources = { default = { "lsp", "path", "buffer" } },
    },
  },
  {
    "neovim/nvim-lspconfig",
    version = "2.5.0",
    lazy = false,
    dependencies = { "mason-org/mason.nvim", "saghen/blink.cmp" },
    config = function()
      vim.lsp.config("pyright", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
              typeCheckingMode = "basic",
            },
          },
        },
      })
      if vim.fn.executable("pyright-langserver") == 1 then
        vim.lsp.enable("pyright")
      else
        vim.notify("Pyright未検出。:MasonInstall pyright 完了後にNeovimを再起動してください。")
      end
    end,
  },
}
