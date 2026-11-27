## dofiles

## Install

```sh
bash -c "$(curl -L https://raw.githubusercontent.com/suzukaze/dotfiles/master/etc/init/install)"
```

## 最小構成の .zshrc

最小構成の .zshrc は minimal ブランチの次の場所にあります。

```
etc/minimal/.zshrc
```

このファイルは `make deploy` ではリンクされません。

### 新しいマシンで使う

`~/.zshrc` がリンクになっていないマシンでの手順です。

1. minimal ブランチの `etc/minimal/.zshrc` を `~/.zshrc` に手動でコピーする

   ```sh
   cp etc/minimal/.zshrc ~/.zshrc
   ```

2. そのマシンだけの設定（プロキシ、社内ツールの PATH など）は `~/.zshrc.local` に書く。このファイルはリポジトリには入れない
3. 必要に応じて、下の「入れると便利なもの」を入れる

### ln しているマシンで動作確認する

`make deploy` で `~/.zshrc` をリンクしているマシンでは、`cp` しないでください。リンク先のリポジトリの `.zshrc` が上書きされます。

コピーせずに、`ZDOTDIR` で読み込むフォルダを指定して試します。

1. minimal ブランチに切り替える（main には `etc/minimal/` がない）

   ```sh
   git switch minimal
   ```

2. 最小構成で zsh を起動する

   ```sh
   ZDOTDIR=$(pwd)/etc/minimal zsh
   ```

3. 試し終わったら、元のシェルに戻る

   ```sh
   exit
   ```

4. 試すとできる `.zcompdump` を削除する

   ```sh
   rm etc/minimal/.zcompdump
   ```

5. main ブランチに戻る

   ```sh
   git switch main
   ```

### 入れると便利なもの

- brew
- peco
- ghq
- tig

### 入れる順番

1. brew
2. peco、ghq、tig

```sh
brew install peco ghq tig
```

### 入力の続きを履歴から表示する（zsh-autosuggestions）

```sh
brew install zsh-autosuggestions
```

`~/.zshrc.local` に次の2行を書きます。

```zsh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#48A477"
source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
```

候補は → キーで確定します。

## Memo

### Unistall brew packages

rm -rf /usr/local/Cellar /usr/local/.git && brew cleanup

## iTerm2 の色とフォント

iTerm2 の設定は手動で行います。

1. iTerm2 の Settings（`⌘,`）を開く
2. Profiles → Default → Colors を開く
3. 右下の Color Presets… から「Dark Background」を選ぶ
4. Profiles → Default → Text → Font で「Monaco」「14」を選ぶ

設定したあとの色は次のとおりです。

| 項目 | 色 |
|---|---|
| Background | `#000000` |
| Foreground | `#bbbbbb` |
| Bold | `#ffffff` |
| Cursor | `#bbbbbb` |
| Cursor Text | `#ffffff` |
| Selection | `#b5d5ff` |
| Selected Text | `#000000` |

| ANSI | Normal | Bright |
|---|---|---|
| Black | `#000000` | `#555555` |
| Red | `#bb0000` | `#ff5555` |
| Green | `#00bb00` | `#55ff55` |
| Yellow | `#bbbb00` | `#ffff55` |
| Blue | `#0000bb` | `#5555ff` |
| Magenta | `#bb00bb` | `#ff55ff` |
| Cyan | `#00bbbb` | `#55ffff` |
| White | `#bbbbbb` | `#ffffff` |

## Licence

[![license](http://img.shields.io/badge/license-MIT-blue.svg?style=flat)](./doc/LICENSE-MIT.txt "License")

Copyright (c) 2014 "BABAROT" b4b4r07

Copyright (c) 2015 Jun Hiroe

Licensed under the [MIT license](./doc/LICENSE-MIT.txt).

Unless attributed otherwise, everything is under the MIT licence. Some stuff is not from me, and without attribution, and I no longer remember where I got it from. I apologize for that.

