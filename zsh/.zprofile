########
# Locale
########
export LANG=en_US.UTF-8

#########################
# Completion directories
#########################
export ZCOMPDIR="$ZDOTDIR/.zsh_completions"
export ZSH_COMPDUMP="$ZCOMPDIR/.zcompdump-${HOST%.local}-${ZSH_VERSION}"

#######################
# History
#######################
export ZHISTDIR="$ZDOTDIR/.shell_history"
export HISTFILE="$ZHISTDIR/.zsh_history"
export HISTSIZE=10000
export SAVEHIST=10000

#######################
# Colors for `ls`
#######################
export LS_COLORS="di=1;35:fi=0;92:or=5;31"

##################
# Homebrew opts
##################
export HOMEBREW_NO_INSTALL_CLEANUP=1
export HOMEBREW_NO_ENV_HINTS=1
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_INSECURE_REDIRECT=1

################
# OpenSSH + Git
################
export SSH_DIR="$HOME/.ssh"
export SSHDOTDIR="$DOTDIR/ssh"
export GITDIR="$DOTDIR/git"

##############
# Pagers
##############
export LESS="--use-color -N -R -J --line-num-width 2 --tilde -DNG"
export BATDOTDIR="$DOTDIR/bat"

