########
# Locale
########
export LANG=en_US.UTF-8

#########################
# ZSH completion variable
#########################
export ZCOMPDIR="$ZDOTDIR/.zsh_completions"

# Override the ZSH_COMPDUMP variable
export ZSH_COMPDUMP="$ZCOMPDIR/.zcompdump-${HOST%.local}-${ZSH_VERSION}"

#######################
# ZSH history variables
#######################
export ZHISTDIR="$ZDOTDIR/.shell_history"
export HISTFILE="$ZHISTDIR/.zsh_history"
export HISTSIZE=1000
export SAVEHIST=2000

#######################
# Colors for ls command
#######################
export LS_COLORS="di=1;35:fi=0;92:or=5;31"

##################
# Homebrew options
##################
export HOMEBREW_NO_INSTALL_CLEANUP=1
export HOMEBREW_NO_ENV_HINTS=1
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_INSECURE_REDIRECT=1

################
# OpenSSH custom
################
export SSH_DIR="$HOME/.ssh"
export SSHDOTDIR="$DOTDIR/ssh"

#############################
# Git configuration directory
#############################
export GITDIR="$DOTDIR/git"

##############
# Nano command
##############
export NANODIR="$DOTDIR/nano"
export NANORC="$NANODIR/nanorc"

##############
# Less command
##############
export LESS="--use-color -N -R -J --line-num-width 2 --tilde -DNG"

#############
# Bat command
#############
export BATDOTDIR="$DOTDIR/bat"

####################################################
# Create directories for ZSH history and completions
####################################################
mkdir -p "$ZCOMPDIR" "$ZHISTDIR"
