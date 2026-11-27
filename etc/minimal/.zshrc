########################################
# 最小構成 .zshrc
#
# 使い方: このファイルを ~/.zshrc に手動でコピーする
# そのマシンだけの設定（プロキシ、社内ツールの PATH など）は
# ~/.zshrc.local に書く（リポジトリには入れない）
########################################
export LANG=ja_JP.UTF-8

# PATH の重複を自動で取り除く
typeset -U path PATH

# Homebrew があれば読み込む（Apple Silicon / Intel / Linux）
for p in /opt/homebrew /usr/local /home/linuxbrew/.linuxbrew; do
  if [[ -x $p/bin/brew ]]; then
    eval "$($p/bin/brew shellenv)"
    break
  fi
done
unset p

# 補完
autoload -Uz compinit && compinit

# 履歴
HISTFILE=$HOME/.zsh-history           # 履歴をファイルに保存する
HISTSIZE=100000                       # メモリ内の履歴の数
SAVEHIST=100000                       # 保存される履歴の数
setopt extended_history               # 履歴ファイルに時刻を記録
setopt hist_ignore_all_dups           # 同じコマンドは古いほうを削除

# プロンプト（右側に git のリポジトリ名とブランチを表示）
PROMPT='$ '
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:*' formats '[%r:%b]'
zstyle ':vcs_info:*' actionformats '[%r:%b|%a]'
add-zsh-hook precmd vcs_info
setopt prompt_subst
RPROMPT='%F{green}${vcs_info_msg_0_}%f'

# エイリアス
alias s='cd ..'
alias la='ls -al'
alias gl='git log --graph --oneline --decorate --all'
(( $+commands[tig] )) && alias t='tig'

# peco があるときだけ Ctrl-R を peco の履歴検索にする
# （ないときは zsh 標準の Ctrl-R が使える）
if (( $+commands[peco] )); then
  peco-select-history() {
    BUFFER=$(fc -lnr 1 | peco --query "$LBUFFER")
    CURSOR=$#BUFFER
    zle reset-prompt
  }
  zle -N peco-select-history
  bindkey '^r' peco-select-history

  # gwt で今のリポジトリのワークツリーを選んで移動（選ばなければ移動しない）
  gwt() {
    local dir=$(git worktree list | peco | awk '{print $1}')
    [[ -n $dir ]] && cd "$dir"
  }

  # ghq もあれば Ctrl-] でリポジトリへ移動
  if (( $+commands[ghq] )); then
    peco-src() {
      local dir=$(ghq list --full-path | peco --query "$LBUFFER")
      if [[ -n $dir ]]; then
        BUFFER="cd ${(q)dir}"
        zle accept-line
      fi
      zle reset-prompt
    }
    zle -N peco-src
    bindkey '^]' peco-src

    # g でリポジトリを選んで移動（選ばなければ移動しない）
    g() {
      local dir=$(ghq list --full-path | peco)
      [[ -n $dir ]] && cd "$dir"
    }
  fi
fi

# そのマシンだけの設定
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
