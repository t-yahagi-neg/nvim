-- ========================================
-- 基本設定
-- ========================================
vim.g.mapleader = " "             -- リーダーキーをSpaceに設定
-- Pythonの推奨インデント設定を無効化
vim.g.python_recommended_style = 0

local opt = vim.opt

opt.shiftwidth = 2                -- インデント幅
opt.showmode = true               -- 現在のモードを表示
opt.number = true                 -- 行番号を表示
opt.relativenumber = true
opt.tabstop = 2                   -- タブ幅
opt.softtabstop = 2
opt.incsearch = true              -- インクリメンタル検索
opt.hlsearch = true
opt.clipboard = "unnamedplus"     -- システムクリップボードと共有
opt.cursorline = true             -- カーソル行を強調表示
opt.cursorcolumn = true           -- カーソル列を強調表示
opt.autoindent = true             -- 自動インデント
opt.expandtab = true              -- タブをスペースに変換
opt.autowrite = true              -- 特定の操作時に自動保存
opt.laststatus = 0                -- ステータスラインを非表示
opt.list = true                   -- 不可視文字を表示
opt.foldmethod = "indent"         -- インデントによる折りたたみ
opt.foldenable = false            -- 折りたたみを無効化
opt.termguicolors = true
opt.splitright = true             -- 左右分割時に右側に開く
opt.splitbelow = true             -- 上下分割時に下側に開く

-- シンタックスハイライト
vim.cmd("syntax on")

-- カーソル行の色
-- vim.cmd("highlight CursorLine ctermfg=Blue ctermbg=Green")

-- ========================================
-- キーバインド
-- ========================================
local map = vim.keymap.set

map("i", "jj", "<Esc>", {
  silent = true,
  desc = "インサートモード解除",
})
-- map("n", "<leader>p", "i")
-- 基本操作
map("n", "<leader>w", "<cmd>write<CR>")
map("n", "<leader>q", "<cmd>quit<CR>")

-- ウィンドウ操作
map("n", "<leader>sv", "<cmd>vsplit<CR>")
map("n", "<leader>sh", "<cmd>split<CR>")

-- 複数行のインデント
map("x", "<Tab>", ">gv")
map("x", "<S-Tab>", "<gv")

-- nvim-treeの幅変更
map("n", "<leader>>", "<cmd>NvimTreeResize +1<CR>", {
  desc = "ファイルツリーを広げる",
})

map("n", "<leader><lt>", "<cmd>NvimTreeResize -1<CR>", {
  desc = "ファイルツリーを狭める",
})

-- 現在行の下に改行して入力開始
map("i", "<C-j>", "<C-o>o", {
  desc = "下に行を追加",
})

-- 現在行の上に改行して入力開始
map("", "<C-k>", "<C-o>O", {
  desc = "上に行を追加",
})

map("i", "<S-Tab>", "<C-d>", {
  desc = "インデントを1段戻す",
})

-- クリップボードの内容を文字単位で貼り付け
local function paste_clipboard(after)
  local text = vim.fn.getreg("+", 1, true)
  vim.api.nvim_put(text, "c", after, true)
end

-- ノーマルモード：カーソルの直後
map("n", "<leader>p", function()
  paste_clipboard(true)
end, {
  desc = "カーソル直後に貼り付け",
})

-- インサートモード：カーソル位置
map("i", "<C-v>", function()
  paste_clipboard(false)
end, {
  desc = "カーソル位置に貼り付け",
})

-- 下に空行を追加（ノーマルモードを維持）
map("n", "<leader>o", "o<Esc>", {
  desc = "下に空行を追加",
})

-- 上に空行を追加（ノーマルモードを維持）
map("n", "<leader>O", "O<Esc>", {
  desc = "上に空行を追加",
})

-- ========================================
-- 括弧・クォーテーションの自動補完
-- ========================================
-- map("i", "{", "{  }<Left><Left>")
-- map("i", "[", "[  ]<Left><Left>")
-- map("i", "(", "(  )<Left><Left>")
-- map("i", '"', '"  "<Left><Left>')
-- map("i", "'", "'  '<Left><Left>")
-- map("i", "{", "{}<Left")
-- map("i", "[", "[]<Left>")
-- map("i", "(", "()<Left>")
-- map("i", '"', '""<Left>')
-- map("i", "'", "''<Left>")

-- ========================================
-- 検索ハイライト解除
-- ========================================
map("n", "<Esc><Esc>", "<cmd>nohlsearch<CR>", {
  silent = true,
  desc = "検索ハイライト解除",
})

-- ========================================
-- カーソル移動
-- ========================================
map({ "n", "x", "s", "o" }, "ss", "^", {
  desc = "行頭の空白以外の先頭文字に移動",
})

map({ "n", "x", "s", "o" }, ";;", "$", {
  desc = "行末に移動",
})

-- ========================================
-- ファイルツリー
-- ========================================
map("n", "<C-t>", "<cmd>NvimTreeToggle<CR>", {
  silent = true,
  desc = "ファイルツリーの表示切替",
})

-- ========================================
-- 入力省略
-- ========================================
vim.cmd("abbr _sh #!/bin/zsh")

-- ========================================
-- ユーザー定義コマンド
-- ========================================
vim.api.nvim_create_user_command("SS", "source $MYVIMRC", {
  desc = "設定ファイルの再読み込み",
})

-- 改行時にコメント記号を自動付与しない
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
  end,
})

-- ========================================
-- Vim-commentary
-- ========================================
-- コメントアウト切替
map("n", "<leader>/", "gcc", {
  remap = true,
  desc = "現在行のコメント切替",
})

map("x", "<leader>/", "gc", {
  remap = true,
  desc = "選択範囲のコメント切替",
})

-- ========================================
-- lazy.nvim
-- ========================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
end

if not vim.g.lazy_did_setup then
  vim.opt.rtp:prepend(lazypath)

  require("lazy").setup({
    { import = "plugins" },
  })
end
