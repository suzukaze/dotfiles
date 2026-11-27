########################################
# 環境変数
export LANG=ja_JP.UTF-8

# PATH の重複を自動で取り除く（exec zsh を繰り返しても PATH が増えない）
typeset -U path PATH

# Homebrew（Apple Silicon と Intel はここで一度だけ判別する）
# 以降の Homebrew のパスは $HOMEBREW_PREFIX を使って書く
if [[ "$(uname -m)" == "arm64" ]]; then
    export HOMEBREW_PREFIX=/opt/homebrew
else
    export HOMEBREW_PREFIX=/usr/local
fi
if [[ -x $HOMEBREW_PREFIX/bin/brew ]]; then
    eval "$($HOMEBREW_PREFIX/bin/brew shellenv)"
fi

# rmでゴミ箱へ
#alias rm='rmtrash'

# コマンドの候補
autoload -U compinit
compinit

# プロンプト 現在のディレクトリ表示
# 複数行の入力や制御構文入力の場合に構文名がプロンプトに表示されている
#PROMPT="%/%% "
#PROMPT2="%_%% "
#SPROMPT="%r is correct? [n,y,a,e]: "

PROMPT="$ "

# 履歴
HISTFILE=$HOME/.zsh-history           # 履歴をファイルに保存する
HISTSIZE=100000                       # メモリ内の履歴の数
SAVEHIST=100000                       # 保存される履歴の数
setopt extended_history               # 履歴ファイルに時刻を記録
function history-all { history -E 1 } # 全履歴の一覧を出力する
setopt hist_ignore_all_dups           # ヒストリに追加されるコマンド行が古いものと同じなら古いものを削除

# iTerm2のタブ名を変更する
function title {
  echo -ne "\033]0;"$*"\007"
}

##################
# http://kitak.hatenablog.jp/entry/2013/05/25/103059
# format解説 http://mollifier.hatenablog.com/entry/20090814/p1
#
# VCSの情報を取得するzshの便利関数 vcs_infoを使う
autoload -Uz vcs_info

# 表示フォーマットの指定
# %b ブランチ情報
# %a アクション名(mergeなど)
zstyle ':vcs_info:*' formats '[%r:%b]'
zstyle ':vcs_info:*' actionformats '[%r:%b|%a]'
precmd () {
    psvar=()
    #LANG=en_US.UTF-8 vcs_info
    LANG=UTF-8 vcs_info
    [[ -n "$vcs_info_msg_0_" ]] && psvar[1]="$vcs_info_msg_0_"
}

# バージョン管理されているディレクトリにいれば表示，そうでなければ非表示
RPROMPT="%1(v|%F{green}%1v%f|)"

#######################################
# peco hitory
#######################################
# http://www.absolute-keitarou.net/blog/?p=1337
function peco-select-history() {
    local tac
    if which tac > /dev/null; then
        tac="tac";
    else
        tac="tail -r"
    fi
    BUFFER=$(history -n 1 | \
        eval $tac | \
        peco --query "$LBUFFER")
    CURSOR=$#BUFFER
    zle clear-screen
}
zle -N peco-select-history
bindkey '^r' peco-select-history

#######################################
# ghq + peco
#######################################
# 外付けSSDがあるMacでは、ghqのリポジトリ置き場をSSDにする
# （ないMacでは .gitconfig の ghq.root = ~/repo/src が使われる）
if [[ -d /Volumes/SSD_Data/repo/src ]]; then
    export GHQ_ROOT=/Volumes/SSD_Data/repo/src
fi

# http://weblog.bulknews.net/post/89635306479/ghq-peco-percol
function peco-src () {
    local selected_dir=$(ghq list --full-path | peco --query "$LBUFFER")
    if [ -n "$selected_dir" ]; then
        BUFFER="cd ${selected_dir}"
        zle accept-line
    fi
    zle clear-screen
}
zle -N peco-src
bindkey '^]' peco-src

########################################
# pcd
########################################
function pcd() {
  local PCD_FILE=$HOME/.peco/.peco-cd
  local PCD_RETURN
  if [ $1 ] && [ $1 = "add" ]; then
    if [ $2 ]; then
      ADD_DIR=$2
      if [ $2 = "." ]; then
        ADD_DIR=$(pwd) 
      fi
      echo "add $ADD_DIR to $PCD_FILE"
      echo $ADD_DIR >> $PCD_FILE
    fi
  elif [ $1 ] && [ $1 = "edit" ]; then
    if [ $EDITOR ]; then
      $EDITOR $PCD_FILE
    fi
  elif [ $1 ] && [ $1 = "." ]; then
    PCD_RETURN=$(/bin/ls -F | grep /$ | sort | peco)
  else
    PCD_RETURN=$(cat $PCD_FILE | sort | peco)
  fi

  if [ $PCD_RETURN ]; then
    cd $PCD_RETURN
  fi
}

propen() {
    local current_branch_name=$(git symbolic-ref --short HEAD | xargs perl -MURI::Escape -e 'print uri_escape($ARGV[0]);')
    git config --get remote.origin.url | sed -e "s/^.*[:\/]\(.*\/.*\).git$/https:\/\/github.com\/\1\//" | sed -e "s/$/pull\/${current_branch_name}/" | xargs open
}

alias s='cd ..'
alias t='tig'
alias gl='git lga'
# g でリポジトリを選んで移動（選ばなければ移動しない）
# source し直したときに古い alias g と衝突しないよう function キーワードで定義する
unalias g 2>/dev/null
function g () {
    local dir=$(ghq list --full-path | peco)
    [[ -n $dir ]] && cd "$dir"
}

# gwt で今のリポジトリのワークツリーを選んで移動（選ばなければ移動しない）
function gwt () {
    local dir=$(git worktree list | peco | awk '{print $1}')
    [[ -n $dir ]] && cd "$dir"
}
#alias gh='hub browse $(ghq list | peco | cut -d "/" -f 2,3)'

export PATH="$HOME/mysql-build/bin:$PATH"
export MRUBY=~/repo/src/github.com/suzukaze/mruby
export PATH=$MRUBY/bin:$PATH
export GOPATH=$HOME/repo
export PATH=$PATH:$GOPATH/bin

export MRUBY_HOME=~/repo/src/github.com/suzukaze/mruby

export PATH="/usr/bin/xiki":$PATH
### Added by the Heroku Toolbelt
export PATH="/usr/local/heroku/bin:$PATH"

export PATH="/Applications/MacVim.app/Contents/MacOS":$PATH
# MacVimのctagsではなくHomebrewのctagsを優先する
export PATH=$HOMEBREW_PREFIX/bin:$PATH

export COFFEE_SCRIPT=~/.npm/coffee-script/1.7.1/package
export PATH=$COFFEE_SCRIPT/bin:$PATH
export PGDATA=$HOMEBREW_PREFIX/var/postgres

export STREEM_HOME=~/repo/src/github.com/suzukaze/streem
export PATH=$STREEM_HOME/bin:$PATH

# JAVA_HOME バージョン切替 1.6, 1.7, 1.8
#export JAVA_HOME=`/System/Library/Frameworks/JavaVM.framework/Versions/Current/Commands/java_home -v "1.8"`
#
#export PATH=${JAVA_HOME}/bin:${PATH}

export JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8

export PATH=$HOME/bin:$PATH

# Androidのメソッド数を数える
alias dex-method-counts=~/repo/src/github.com/mihaip/dex-method-counts/dex-method-counts

#todo
export TODO_DB_PATH=$HOME/Dropbox/todo.json

#export PATH=$HOME/.nodebrew/current/bin:$PATH

if [[ "$HOMEBREW_PREFIX" == "/opt/homebrew" ]]; then
    export PATH="$HOMEBREW_PREFIX/opt/mysql@8.0/bin:$PATH"
    # 後から追加した 5.7 のほうが 8.0 より優先される
    export PATH="$HOMEBREW_PREFIX/opt/mysql@5.7/bin:$PATH"
else
    export PATH="$HOMEBREW_PREFIX/opt/mysql@5.7/bin:$PATH"
fi

# AnyEnv
#if [ -d $HOME/.anyenv ] ; then
#    export PATH="$HOME/.anyenv/bin:$PATH"
#    eval "$(anyenv init -)"
#fi

export PATH="$HOMEBREW_PREFIX/opt/bison/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/libxml2/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/bzip2/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/curl/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/libiconv/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/krb5/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/openssl@3/bin:$PATH"
export PATH="$HOMEBREW_PREFIX/opt/icu4c/bin:$PATH"

export PKG_CONFIG_PATH="$HOMEBREW_PREFIX/opt/krb5/lib/pkgconfig:$PKG_CONFIG_PATH"
export PKG_CONFIG_PATH="$HOMEBREW_PREFIX/opt/openssl@3/lib/pkgconfig:$PKG_CONFIG_PATH"
export PKG_CONFIG_PATH="$HOMEBREW_PREFIX/opt/icu4c/lib/pkgconfig:$PKG_CONFIG_PATH"

export PATH="$PATH":"$HOME/.pub-cache/bin"

# node
#export PATH="$HOME/.nodenv/bin:$PATH"
#eval "$(nodenv init -)"

export PATH=/usr/local/share/dotnet/dotnet:$PATH

alias la='ls -al'

# zsh-autosuggestions.zsh（brew install zsh-autosuggestions）
# ctrl-fで候補を選択する
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=green" #候補の色
if [[ -f $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    source $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh
elif [[ -f ~/dotfiles/local/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
    # Homebrew で入れていないMacでは、以前 git clone したものを使う
    source ~/dotfiles/local/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# MacDown 3000（「macdown ファイル名」で開く）
alias macdown='"/Applications/MacDown 3000.app/Contents/SharedSupport/bin/macdown"'

# ruby gem
#export PATH="$HOME/.gem/ruby/*/bin:$PATH"
export PATH=$PATH:/Volumes/SSD_Data/Library/Android/sdk/platform-tools
export PATH="$HOMEBREW_PREFIX/opt/postgresql@16/bin:$PATH"

# rbenv の Ruby を Homebrew の Ruby より優先するため、PATH 設定の最後で初期化する
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
