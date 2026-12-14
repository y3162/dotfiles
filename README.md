# dotfiles

## セットアップ

リポジトリのルートで実行します。

```sh
bash setup.sh
```

| 設定先 | 処理 |
| --- | --- |
| `~/.config/nvim` | リポジトリの `nvim/` へのシンボリックリンクを作成 |
| `~/.config/wezterm` | リポジトリの `wezterm/` へのシンボリックリンクを作成 |
| `~/.zshrc` | 実ファイルを維持し、リポジトリの `.zshrc` を読み込む行を追加 |

