###########
# Early init
###########
# Ensure required dirs exist before compinit runs.
mkdir -p -- "$ZCOMPDIR"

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
  /opt/homebrew/opt/coreutils/libexec/gnubin
  /opt/homebrew/opt/gnu-sed/libexec/gnubin
  /opt/homebrew/opt/findutils/libexec/gnubin
  /opt/homebrew/opt/grep/libexec/gnubin
  /opt/homebrew/opt/gnu-tar/libexec/gnubin
  "$HOME/.local/bin"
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
ZSH_THEME=""
plugins=(git colorize colored-man-pages conda-env)
fpath=(/opt/homebrew/share/zsh-completions $fpath)
unsetopt BG_NICE
source "$ZSH/oh-my-zsh.sh"   # OMZ will run compinit once with our styles.

# History size override (keep values after OMZ may set its own defaults)
HISTSIZE=200000
SAVEHIST=200000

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

####################################
# Optional: gsutil Python interpreter
####################################
: "${CLOUDSDK_PYTHON:=/opt/homebrew/bin/python3}"
export CLOUDSDK_PYTHON

#############
# Terminal
#############
export TERM="xterm-256color"

##########################
# Conda (managed by conda)
# [replaced by canonical >>> conda initialize >>> block at end of file]
##########################
# __conda_setup="$("$HOME/miniconda3/bin/conda" 'shell.zsh' 'hook' 2>/dev/null)"
# if [[ $? -eq 0 ]]; then
#   eval "$__conda_setup"
# else
#   if [[ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]]; then
#     . "$HOME/miniconda3/etc/profile.d/conda.sh"
#   else
#     path=("$HOME/miniconda3/bin" $path)
#   fi
# fi
# unset __conda_setup

# Load LS_COLORS from ~/.dircolors if present
if command -v gdircolors >/dev/null 2>&1; then
  eval "$(gdircolors -b ~/.dircolors 2>/dev/null || gdircolors -b)"
elif command -v dircolors >/dev/null 2>&1; then
  eval "$(dircolors -b ~/.dircolors 2>/dev/null || dircolors -b)"
fi

##############################################################################################
# MOTD disabled — replace `: << 'EOF'` with `cat << 'EOF'` below to re-enable
: << 'EOF'
                                                                                                              
                                ▒▒░                                        ░▒▒                                
                                   ░▒▓▒░                              ░░▓▒░                                   
                                        ░▓▓▒          ▒▒          ▒▓▓░                                        
                                           ▒▒   ░░    ▒▒     ░   ▒▒                                           
                                           ▒▒    ░▓▒  ▒▒  ▒▓░    ▒▒                                           
                                           ▒▓       ▒▓▒▒▓▒       ▒▒                                           
                                           ▒▓        ▒██▒        ▓▒                                           
                                           ▒▓       ▒████▒       ▓▒                                           
                                           ░▒█▓▒    ░▓██▓░    ░▓█▒░                                           
                         ▒▒▒▒░░░               ▒▓█▒░▓█████░▒█▓▒               ░░░▒▒▒▒                         
                        ▒████████████▓▓▒░         ░▓██████▓░         ░▒▒▓████████████▒                        
                         ▒█████████████████████▓▒▒░▒██████▒░▒▒▓█████████████████████▒                         
                           ░▓████████████████████████████████████████████████████▓░                           
                               ░▓█████████████▓▒▓█▓░▓████▓░▓██▒▓█████████████▓░░                              
                                           ░▒█▓▒  ▒█░▓██▓░▓▓  ▒▓█▒░                                           
                                          ▓▒    ▒█░ ▒████▒ ░█▒    ▒▓                                          
                                         ░▓░  ▒▓░   ▓████▓   ░▓▒   ▓░                                         
                                         ▒▓░░█░    ░▓█████░    ░█░ ▓▒                                         
                                         ▒▒  ░█░   ░██████░   ░█░  ▒▒                                         
                                         ▓    ░▓░  ░▓█████░  ░▓░    ▓                                         
                                        ▒▒     ░▓░  ▒████▓  ░▓░     ▒▒                                        
                                       ░▓░      ░▓░  ▒██▒  ░█░      ░█░                                       
                                       ▒░         ▓░  ░░  ░▓░        ░▒                                       
                                      ▒▒          ░█░    ░▓▒          ▒▒                                      
                                     ░▒          ▒▓        ▓▒          ▒░                                     
                                    ░▒          ▒▓░         ▓▒          ▒░                                    
                                   ▒▒         ░▓░            ░▓░         ▒▒                                   
                                  ▒░         ▓▒                ▒▓         ░▒                                  
                                 ▒        ░▓▒                    ▒▓░        ▒                                 
                                        ░▓░                        ░▓░                                        
                                     ░▒░                              ░▒▒                                     
                                  ▒▒░                                    ░▒▒                                  
                                                                                                              
                                                                                                              
EOF
##############################################################################################

# --- External plugins ---
# Autosuggestions (ghost text from history)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting (must be last plugin sourced)
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval "$(starship init zsh)"

# Machine-specific overrides (not tracked)
[[ -f "${ZDOTDIR}/zlocal" ]] && source "${ZDOTDIR}/zlocal"
