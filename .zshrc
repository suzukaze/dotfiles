########################################
# 環境変数
export LANG=ja_JP.UTF-8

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
alias g='cd $(ghq root)/$(ghq list | peco)'
alias gh='hub browse $(ghq list | peco | cut -d "/" -f 2,3)'

export PATH="$HOME/mysql-build/bin:$PATH"
export MRUBY=~/repo/src/github.com/suzukaze/mruby
export PATH=$MRUBY/bin:$PATH:
export GOROOT=/usr/local/opt/go/libexec
export PATH=$PATH:$GOROOT/bin
export GOPATH=$HOME/repo
export PATH=$PATH:$GOPATH/bin
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"

export MRUBY_HOME=~/repo/src/github.com/suzukaze/mruby

export PATH="/usr/bin/xiki":$PATH
### Added by the Heroku Toolbelt
export PATH="/usr/local/heroku/bin:$PATH"

export PATH="/Applications/MacVim.app/Contents/MacOS":$PATH
# MacVimのctagsではなく/usr/local/bin/ctagsを優先する
# brew
export PATH=/usr/local/bin:$PATH
#export BREW=~/brew
#export PATH=$BREW/bin:$PATH
# ctags -R -f .tags   # .ctagsを作成するコマンド
# ctags --langmap=RUBY:.rb --exclude="*.js"  --exclude=".git*" -R .
#alias ctags="`brew --prefix`/bin/ctags"

export COFFEE_SCRIPT=~/.npm/coffee-script/1.7.1/package
export PATH=$COFFEE_SCRIPT/bin:$PATH
export PGDATA=/usr/local/var/postgres

export STREEM_HOME=~/repo/src/github.com/suzukaze/streem
export PATH=$STREEM_HOME/bin:$PATH

# JAVA_HOME バージョン切替 1.6, 1.7, 1.8
#export JAVA_HOME=`/System/Library/Frameworks/JavaVM.framework/Versions/Current/Commands/java_home -v "1.8"`
#export PATH=${JAVA_HOME}/bin:${PATH}

export JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8

export PATH=$HOME/bin:$PATH

# Android
export ADB_PECO_HOME=~/repo/src/github.com/tomorrowkey/adb-peco/
export PATH=$ADB_PECO_HOME/bin:$PATH
alias restart-adb='adb kill-server; adb start-server'
alias uninstallapp='adbp shell pm list package | sed -e s/package:// | peco | xargs adbp uninstall'
alias installapp='find ./ -name *.apk | peco | xargs adb install -r'

# Androidのメソッド数を数える
alias dex-method-counts=~/repo/src/github.com/mihaip/dex-method-counts/dex-method-counts

# cocos2d ダウンロード
# Add environment variable COCOS_CONSOLE_ROOT for cocos2d-x
export COCOS_CONSOLE_ROOT=~/work/cocos2d-x-3.3/tools/cocos2d-console/bin
export PATH=$COCOS_CONSOLE_ROOT:$PATH
# Add environment variable COCOS_X_ROOT for cocos2d-x
export COCOS_X_ROOT=~/work/cocos2d-x-3.3
export PATH=$COCOS_X_ROOT:$PATH

# cocos2d git
# Add environment variable COCOS_CONSOLE_ROOT for cocos2d-x
#export COCOS_CONSOLE_ROOT=~/repo/src/github.com/suzukaze/cocos2d-x/tools/cocos2d-console/bin
#export PATH=$COCOS_CONSOLE_ROOT:$PATH
# Add environment variable COCOS_TEMPLATES_ROOT for cocos2d-x
#export COCOS_TEMPLATES_ROOT=~/repo/src/github.com/suzukaze/cocos2d-x/templates
#export PATH=$COCOS_TEMPLATES_ROOT:$PATH

# Add environment variable COCOS_TEMPLATES_ROOT for cocos2d-x
export COCOS_TEMPLATES_ROOT=~/work/cocos2d-x-3.3/templates
export PATH=$COCOS_TEMPLATES_ROOT:$PATH

# Add environment variable NDK_ROOT for cocos2d-x
export NDK_ROOT=~/work/android/android-ndk-r9d
export PATH=$NDK_ROOT:$PATH

# Add environment variable ANDROID_SDK_ROOT for cocos2d-x
export ANDROID_SDK_ROOT=~/work/android/sdk
export PATH=$ANDROID_SDK_ROOT:$PATH
export PATH=$ANDROID_SDK_ROOT/tools:$ANDROID_SDK_ROOT/platform-tools:$PATH

export ANT_ROOT=~/work/ant/apache-ant-1.9.4/bin
export PATH=$ANT_ROOT:$PATH

export APPENGINE_SDK_HOME=/usr/local/opt/app-engine-java/libexec

#todo
export TODO_DB_PATH=$HOME/Dropbox/todo.json

export PATH=$HOME/.nodebrew/current/bin:$PATH

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

export PATH="/usr/local/opt/openssl/bin:$PATH"
export PATH="/usr/local/opt/mysql@5.7/bin:$PATH"

if [ -d $HOME/.anyenv ] ; then
    export PATH="$HOME/.anyenv/bin:$PATH"
    eval "$(anyenv init -)"
fi

export PATH="/usr/local/opt/bison/bin:$PATH"
export PATH="/usr/local/opt/libxml2/bin:$PATH"
export PATH="/usr/local/opt/bzip2/bin:$PATH"
export PATH="/usr/local/opt/curl/bin:$PATH"
export PATH="/usr/local/opt/libiconv/bin:$PATH"
export PATH="/usr/local/opt/krb5/bin:$PATH"
export PATH="/usr/local/opt/openssl@1.1/bin:$PATH"
export PATH="/usr/local/opt/icu4c/bin:$PATH"

export PKG_CONFIG_PATH="/usr/local/opt/krb5/lib/pkgconfig:$PKG_CONFIG_PATH"
export PKG_CONFIG_PATH="/usr/local/opt/openssl@1.1/lib/pkgconfig:$PKG_CONFIG_PATH"
export PKG_CONFIG_PATH="/usr/local/opt/icu4c/lib/pkgconfig:$PKG_CONFIG_PATH"

export PATH="$PATH":"$HOME/.pub-cache/bin"

