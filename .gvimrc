set nocompatible
set notitle
set ruler
set number         " 行番号を表示する
set cursorline     " カーソル行の背景色を変える
set laststatus=2   " ステータス行を常に表示
set cmdheight=2    " メッセージ表示欄を2行確保
set showmatch      " 対応する括弧を強調表示
set helpheight=999 " ヘルプを画面いっぱいに開く
set list           " 不可視文字を表示
" 不可視文字の表示記号指定
set listchars=tab:▸\ ,eol:↲,extends:❯,precedes:❮

" カーソル移動関連の設定
set backspace=indent,eol,start " Backspaceキーの影響範囲に制限を設けない
set whichwrap=b,s,h,l,<,>,[,]  " 行頭行末の左右移動で行をまたぐ
set scrolloff=8                " 上下8行の視界を確保
set sidescrolloff=16           " 左右スクロール時の視界を確保
set sidescroll=1               " 左右スクロールは一文字づつ行う

"ファイルの設定
set confirm "保存されていないファイルがあるときは終了前に保存確認
set hidden "保存されていないファイルがあるときでも別のファイルを開くことが出来る
set autoread "外部でファイルに変更がされた場合は読みなおす
set nobackup "ファイル保存時にバックアップファイルを作らない
set noswapfile "ファイル編集中にスワップファイルを作らない

"検索の設定
set hlsearch "検索文字列をハイライトする
set incsearch "インクリメンタルサーチを行う
set ignorecase "大文字と小文字を区別しない
set smartcase "大文字と小文字が混在した言葉で検索を行った場合に限り、大文字と小文字を区別する
set wrapscan "最後尾まで検索を終えたら次の検索で先頭に移る
set gdefault "置換の時 g オプションをデフォルトで有効にする

"ビープ音すべてを無効にする
set visualbell t_vb=
set noerrorbells "エラーメッセージの表示時にビープを鳴らさない

" コマンドラインモードでTABキーによるファイル名補完を有効にする
set wildmenu wildmode=list:longest,full
" コマンドラインの履歴を10000件保存する
set history=10000

" OSのクリップボードをレジスタ指定無しで Yank, Put 出来るようにする
set clipboard=unnamed,unnamedplus
" マウスの入力を受け付ける
set mouse=a

" insertモードから抜ける
imap <C-j> <esc>

"インデント4
set expandtab "タブ入力を複数の空白入力に置き換える
set tabstop=4 "画面上でタブ文字が占める幅
set shiftwidth=4 "自動インデントでずれる幅
set softtabstop=4 "連続した空白に対してタブキーやバックスペースキーでカーソルが動く幅
set autoindent "改行時に前の行のインデントを継続する
set smartindent "改行時に入力された行の末尾に合わせて次の行のインデントを増減する

"goはハードタブ
autocmd FileType go set noexpandtab  "ソフトタブを無効にする
autocmd FileType go set tabstop=4
autocmd FileType go set shiftwidth=4
autocmd FileType go set softtabstop=4
autocmd FileType makefile set noexpandtab  "ソフトタブを無効にする
autocmd FileType makefile set tabstop=4
autocmd FileType makefile set shiftwidth=4
autocmd FileType makefile set softtabstop=4
autocmd FileType py set noexpandtab  "ソフトタブを無効にする
autocmd FileType py set tabstop=4
autocmd FileType py set shiftwidth=4
autocmd FileType py set softtabstop=4

filetype plugin indent on     " required!
filetype indent on

"MacVimで記号モードでIME解除
set imdisable

" 挿入モードでのカーソル移動
"inoremap <C-j> <Down>
"inoremap <C-k> <Up>
"inoremap <C-h> <Left>
inoremap <C-l> <Right>

"括弧の補完
inoremap {<Enter> {}<Left><CR><ESC><S-o>
inoremap { {}<Left>
inoremap {} {}
inoremap [ []<Left>
inoremap [] []
inoremap ( ()<Left>
inoremap () ()
inoremap " ""<Left>
inoremap "" ""
inoremap ' ''<Left>
inoremap '' ''

nnoremap <silent><C-w> :syntax on<CR>

"ctags
set tags+=.git/tags

"go
set rtp+=$GOROOT/misc/vim
exe "set rtp+=".globpath($GOPATH, "src/github.com/nsf/gocode/vim")
let g:sonictemplate_vim_template_dir='/Users/hiroejun/.vim/bundle/sonictemplate-vim/template/go'
set completeopt=menuone "<C-x><C-o>のあとにプレビューウィンドウを表示しない

set runtimepath^=~/.vim/bundle/ctrlp.vim

"末尾スペース
"set list
"set listchars=tab:>-,trail:-,extends:>,precedes:<,nbsp:%

" 全角スペース
"autocmd ColorScheme * hi link TwoByteSpace Error
"autocmd VimEnter,WinEnter * let w:m_tbs = matchadd("TwoByteSpace", '　')

" NeoBundle がインストールされていない時、
" もしくは、プラグインの初期化に失敗した時の処理
"function! s:WithoutBundles()
"  colorscheme desert
  " その他の処理
"endfunction

" NeoBundle よるプラグインのロードと各プラグインの初期化
"function! s:LoadBundles()
  " 読み込むプラグインの指定
"  NeoBundle 'Shougo/neobundle.vim'
"  NeoBundle 'Shougo/unite.vim'
"  NeoBundle 'tpope/vim-surround'
  " ...
  " 読み込んだプラグインの設定
  " ...
"endfunction

" NeoBundle がインストールされているなら LoadBundles() を呼び出す
" そうでないなら WithoutBundles() を呼び出す
"function! s:InitNeoBundle()
"  if isdirectory(expand("~/.vim/bundle/neobundle.vim/"))
"    filetype plugin indent off
"    if has('vim_starting')
"      set runtimepath+=~/.vim/bundle/neobundle.vim/
"    endif
"    try
"      call neobundle#begin(expand('~/.vim/bundle/'))
"	  NeoBundleFetch 'Shougo/neobundle.vim'
"      call neobundle#end()
"      call s:LoadBundles()
"    catch
"      call s:WithoutBundles()
"    endtry 
"  else
"    call s:WithoutBundles()
"  endif
"
"  filetype indent plugin on
"  syntax on
"endfunction

"call s:InitNeoBundle()


if has('vim_starting')
    set runtimepath+=~/.vim/bundle/neobundle.vim
"    call neobundle#begin(expand('~/.vim/bundle/'))
"    NeoBundleFetch 'Shougo/neobundle.vim'
"    call neobundle#end()
endif
"insert here your Neobundle plugins"
"NeoBundle 'scrooloose/nerdtree'
nnoremap <silent><C-e> :NERDTreeToggle<CR>

"NeoBundle 'w0ng/vim-hybrid'
"NeoBundle 'chriskempson/vim-tomorrow-theme'
nnoremap <silent><C-w> :syntax on<CR>
""set background=dark
""colorscheme Tomorrow-Night

"let g:hybrid_use_iTerm_colors = 1
"colorscheme hybrid
"syntax on

""autocmd FileType h colorscheme Tomorrow-Night
""autocmd FileType c colorscheme Tomorrow-Night
""autocmd FileType cpp colorscheme Tomorrow-Night
""autocmd FileType mm colorscheme Tomorrow-Night
""autocmd FileType go colorscheme Tomorrow-Night
""autocmd FileType ruby colorscheme Tomorrow-Night
""autocmd FileType java colorscheme Tomorrow-Night
""autocmd FileType vim colorscheme Tomorrow-Night
""autocmd FileType zsh colorscheme Tomorrow-Night
""autocmd FileType text colorscheme Tomorrow-Night
""autocmd FileType markdown colorscheme Tomorrow-Night
""autocmd FileType html colorscheme Tomorrow-Night
""autocmd FileType css colorscheme Tomorrow-Night
""autocmd FileType json colorscheme Tomorrow-Night
""autocmd FileType git colorscheme Tomorrow-Night
""autocmd FileType makefile  colorscheme Tomorrow-Night
""autocmd FileType sh colorscheme Tomorrow-Night
""autocmd FileType dockerfile colorscheme Tomorrow-Night
""autocmd FileType gitignore colorscheme Tomorrow-Night

hi Normal		guifg=black			guibg=white			gui=none

