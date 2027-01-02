# nvim

macOS・zsh 向けの Neovim、tmux、tmuxinator 設定。実体はこのリポジトリに置き、各アプリの設定先から参照します。

## セットアップ

Git、Neovim、tmux、tmuxinator、ripgrep を用意します。アイコン表示には Nerd Font を使用します。
以下は新規環境用です。既存の設定がある場合は先に退避してください。リンク作成先に既存のディレクトリがある場合はそのまま実行しないでください。

```zsh
mkdir -p ~/opt/dotfiles ~/.config/nvim/lua
git clone https://github.com/t-yahagi-neg/nvim.git ~/opt/dotfiles/nvim
ln -s ~/opt/dotfiles/nvim/init.lua ~/.config/nvim/init.lua
ln -s ~/opt/dotfiles/nvim/lua/plugins ~/.config/nvim/lua/plugins
ln -s ~/opt/dotfiles/nvim/snippets ~/.config/nvim/snippets
ln -s ~/opt/dotfiles/nvim/tmuxinator ~/.config/tmuxinator
ln -s ~/opt/dotfiles/nvim/tmux/.tmux.conf ~/.tmux.conf
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Neovim 初回起動時に lazy.nvim を取得します。必要に応じて `:Lazy sync` を実行してください。
tmux 起動後は Ctrl-s に続いて Shift-i でプラグインを導入します。Ctrl-s で端末が止まる場合は Ctrl-q で再開し、シェルで `stty -ixon` を実行します。

## Neovim

init.lua はスペース2文字、相対行番号、クリップボード共有、インクリメンタル検索を設定。リーダーキーは Space です。

| キー | 操作 |
|---|---|
| 挿入中 jj | ノーマルモードに戻る |
| Space w / q | 保存 / 閉じる |
| Space sv / sh | 縦分割 / 横分割 |
| ss / ;; | 行頭の最初の文字 / 行末 |
| Space / | コメント切替 |
| Ctrl-t または Ctrl-n / Space e | ツリー切替 / 現在のファイルを表示 |
| Space ff / fg / fb / fr | ファイル / 全文 / バッファ / 履歴検索 |
| Space fh / fw / fk / fc / fy | ヘルプ / 単語 / キー / コマンド / レジスタ検索 |

lua/plugins/ の設定：nvim-autopairs（括弧補完）、catppuccin（Macchiato）、indent-blankline.nvim（インデントガイド）、nvim-tree.lua（左側のファイルツリー）、telescope.nvim（検索）。依存プラグインは plenary.nvim と nvim-web-devicons。

## tmux

tmux/.tmux.conf でプレフィックスを Ctrl-s に変更。続けて r で再読み込み。マウス有効、ウィンドウ・ペイン番号は1始まり、コピーは vi 方式で v が選択開始です。

TPM で tmux-sensible（基本設定）、tmux-resurrect（セッション保存・復元）、tmux-pain-control（ペイン操作）、tmux-yank（コピー連携）を管理します。

## tmuxinator

- `tmuxinator start tmux_settings`：設定編集用の4ペイン。
- `tmuxinator start dokushu`：Python学習用の4ペイン。事前に tmuxinator/dokushu.yml の作業先を自分の環境に合わせてください。学習用ファイルは同梱していません。
