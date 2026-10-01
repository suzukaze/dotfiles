DOTFILES_GITHUB   := "https://github.com/suzukaze/dotfiles"
DOTFILES_EXCLUDES := .DS_Store .git .gitmodules .travis.yml .config
DOTFILES_TARGET   := $(wildcard .??*) bin
DOTFILES_DIR      := $(PWD)
DOTFILES_FILES    := $(filter-out $(DOTFILES_EXCLUDES), $(DOTFILES_TARGET))
# フォルダごとではなく、ファイル単位でリンクするもの（~/.config は他のアプリも使うため）
DOTFILES_NESTED   := .config/git/ignore

all: install

test:
	@prove $(PROVE_OPT) $(wildcard ./etc/test/*_test.pl)

help:
	@echo "make list           #=> List the files"
	@echo "make update         #=> Fetch changes"
	@echo "make deploy         #=> Create symlink"
	@echo "make init           #=> Setup environment"
	@echo "make install        #=> Updating, deploying and initializng"
	@echo "make clean          #=> Remove the dotfiles"
	@echo "make brew           #=> Update brew packages"
	@echo "make cask           #=> Update cask packages"

list:
	@$(foreach val, $(DOTFILES_FILES) $(DOTFILES_NESTED), ls -dF $(val);)

update:
	git pull origin $$(git rev-parse --abbrev-ref HEAD)
	git submodule init
	git submodule update
	git submodule foreach git pull

deploy:
	@echo 'Start deploy dotfiles current directory.'
	@echo 'If this is "dotdir", curretly it is ignored and copy your hand.'
	@echo ''
	@$(foreach val, $(DOTFILES_FILES), ln -sfnv $(abspath $(val)) $(HOME)/$(val);)
	@# 既にリンクではない実ファイルがある場合は .bak に退避してからリンクする
	@$(foreach val, $(DOTFILES_NESTED), mkdir -p $(HOME)/$(dir $(val)); \
		if [ -e $(HOME)/$(val) ] && [ ! -L $(HOME)/$(val) ]; then mv -v $(HOME)/$(val) $(HOME)/$(val).bak; fi; \
		ln -sfnv $(abspath $(val)) $(HOME)/$(val);)

init:
	@$(foreach val, $(wildcard ./etc/init/*.sh), bash $(val);)
ifeq ($(shell uname), Darwin)
	@$(foreach val, $(wildcard ./etc/init/osx/*.sh), bash $(val);)

homebrew:
	@bash $(DOTFILES_DIR)/etc/init/osx/install_homebrew.sh

brew: homebrew
	@bash $(DOTFILES_DIR)/etc/init/osx/Brewfile

endif

install: update deploy init
	@exec $$SHELL

clean:
	@echo 'Remove dot files in your home directory...'
	@-$(foreach val, $(DOTFILES_FILES) $(DOTFILES_NESTED), rm -vrf $(HOME)/$(val);)
	-rm -rf $(DOTFILES_DIR)

