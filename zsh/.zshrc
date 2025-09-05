###########
# Early init
###########
# Ensure required dirs exist before compinit runs.
mkdir -p -- "$ZCOMPDIR" "$ZHISTDIR"

# Use Zsh arrays and dedup.
typeset -U path PATH
typeset -U fpath FPATH
typeset -U manpath MANPATH

#####################
# PATH and MANPATH
#####################
path=(
  /opt/homebrew/bin
  /opt/homebrew/sbin
  /opt/homebrew/opt/postgresql@16/bin
  /opt/homebrew/opt/coreutils/libexec/gnubin
  /opt/homebrew/opt/openjdk@17/bin
  "$HOME/local/gridss"
  "$HOME/bin/ucsc"
  $path
)

manpath=(
  /opt/homebrew/opt/coreutils/libexec/gnuman
  $manpath
)

# pkg-config (keep additive, avoid duplicates)
export PKG_CONFIG_PATH="/opt/homebrew/opt/zlib/lib/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

#############################
# Completion styles (pre-OMZ)
#############################
# Cache and dump location before compinit runs.
zmodload zsh/complist
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$ZCOMPDIR"
zstyle ':completion:*' dumpfile "$ZSH_COMPDUMP"
zstyle ':completion:*' menu select
zstyle ':completion:*:default' list-colors 'ma=48;5;235;1'
export ZSH_CACHE_DIR="$ZCOMPDIR"

################
# Oh My Zsh
################
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git colorize colored-man-pages)
source "$ZSH/oh-my-zsh.sh"   # OMZ will run compinit once with our styles.

################
# Options, funcs
################
source "$ZDOTDIR/zoptions"
source "$ZDOTDIR/zffs"
source "$ZDOTDIR/zfgit"
source "$ZDOTDIR/zfssh"
source "$ZDOTDIR/zloadenv"

########################################
# Generate SSH config from template once
########################################
if [[ ! -f "$SSHDOTDIR/sshconfig" ]]; then
  /bin/sh "$SSHDOTDIR/generate_sshconfig.sh"
fi

##############
# Aliases
##############
source "$ZDOTDIR/zaliases"

###############
# Google Cloud
###############
# PATH + completion
if [[ -f "$HOME/google-cloud-sdk/path.zsh.inc" ]]; then
  . "$HOME/google-cloud-sdk/path.zsh.inc"
fi
if [[ -f "$HOME/google-cloud-sdk/completion.zsh.inc" ]]; then
  . "$HOME/google-cloud-sdk/completion.zsh.inc"
fi

####################################
# Optional: gsutil Python interpreter
####################################
: "${CLOUDSDK_PYTHON:=/opt/homebrew/bin/python3}"
export CLOUDSDK_PYTHON

#############
# Terminal
#############
export TERM="xterm-256color-custom"

############################
# LS_COLORS via dircolors
############################
if command -v dircolors >/dev/null 2>&1; then
  [[ -f "$HOME/.dircolors" ]] && eval "$(dircolors "$HOME/.dircolors")"
fi

##########################
# Conda (managed by conda)
##########################
__conda_setup="$("$HOME/miniconda3/bin/conda" 'shell.zsh' 'hook' 2>/dev/null)"
if [[ $? -eq 0 ]]; then
  eval "$__conda_setup"
else
  if [[ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]]; then
    . "$HOME/miniconda3/etc/profile.d/conda.sh"
  else
    path=("$HOME/miniconda3/bin" $path)
  fi
fi
unset __conda_setup

