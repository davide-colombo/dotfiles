# Insert Homebrew in the path
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

# Export postgresql commands
export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"

# Add GNU coreutils to PATH
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"

# Add GNU coreutils man pages to MANPATH
export MANPATH="/opt/homebrew/opt/coreutils/libexec/gnuman:$MANPATH"

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# For pkg-config zlib
# Needed for the memcache php extension
export PKG_CONFIG_PATH="/opt/homebrew/opt/zlib/lib/pkgconfig"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="robbyrussell"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.

#########
# Plugins
#########
plugins=(git colorize colored-man-pages)

################
# Load oh-my-zsh
################
source "$ZSH/oh-my-zsh.sh"

####################
# User configuration
####################

# export MANPATH="/usr/local/man:$MANPATH"

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

#######################################
# Set the location for completion files
#######################################
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$ZCOMPDIR"
zstyle ':completion:*' dumpfile "$ZCOMPDIR/.zcompdump-$HOST"



##################
# Load ZSH options
##################
source "$ZDOTDIR/zoptions"

###################################
# Load ZSH function for file system
###################################
source "$ZDOTDIR/zffs"

##############################
# Load ZSH custom git function
##############################
source "$ZDOTDIR/zfgit"

##############################
# Load ZSH custom SSH function
##############################
source "$ZDOTDIR/zfssh"

############################
# Load the environment files
############################
source "$ZDOTDIR/zloadenv"

########################################
# Generate SSH config file from template
########################################
if [ ! -f "$SSHDOTDIR/sshconfig" ]; then
    echo "Generating sshconfig file..."
    /bin/sh "$SSHDOTDIR/generate_sshconfig.sh"
    echo "Done"
fi
##############
# Load aliases
##############
source "$ZDOTDIR/zaliases"

##############
# Google Cloud
##############

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/davidecolombo/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/davidecolombo/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/davidecolombo/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/davidecolombo/google-cloud-sdk/completion.zsh.inc'; fi

###################################
# Source Homebrew completion script
###################################

if type brew &>/dev/null; then
  FPATH=$(brew --prefix)/share/zsh/site-functions:$FPATH
  autoload -Uz compinit
  compinit
fi

###############################
# Change highlighted text color
###############################

autoload -U colors && colors
zstyle ':completion:*:default' list-colors 'ma=48;5;235;1'
zstyle ':completion:*' menu select

# Export the updated PATH
export PATH

####################################
# Gsutil python interpreter settings
####################################

export CLOUDSDK_PYTHON="/usr/local/bin/python3"

##############
# CUSTOM XTERM
##############
export TERM=xterm-256color-custom


############################
# Set the LS_COLORS variable
############################
eval "$(dircolors ~/.dircolors)"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/Users/davidecolombo/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/Users/davidecolombo/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/Users/davidecolombo/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/Users/davidecolombo/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

