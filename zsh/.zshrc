#####################################################################
# ~/dotfiles/zsh/.zshrc — interactive shells (no Oh My Zsh; everything
# that was used from it is defined natively below or in zoptions/zaliases)
#####################################################################

# PATH for non-login interactive shells (login shells got it from .zprofile)
[[ -o login ]] || source "$ZDOTDIR/zpath"

# Cache dir for generated init scripts (regenerated when their sources change)
_zcache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
[[ -d $_zcache ]] || mkdir -p -- "$_zcache"
[[ -d $ZCOMPDIR ]] || mkdir -p -- "$ZCOMPDIR"

################
# Options, keys
################
source "$ZDOTDIR/zoptions"

##########################
# LS_COLORS (cached gdircolors output; single source of colours)
##########################
() {
  local dc=${commands[gdircolors]:-$commands[dircolors]} cache=$_zcache/dircolors.zsh
  [[ -n $dc ]] || return 0
  if [[ ! -s $cache || $HOME/.dircolors -nt $cache || $dc -nt $cache ]]; then
    { "$dc" -b "$HOME/.dircolors" 2>/dev/null || "$dc" -b } >| "$cache"
  fi
  source "$cache"
}

#############
# Completion
#############
zmodload zsh/complist
zstyle ':completion:*' use-cache yes
zstyle ':completion:*' cache-path "$ZCOMPDIR"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}' 'r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' special-dirs true
zstyle ':completion:*:cd:*' tag-order local-directories directory-stack path-directories
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#) ([0-9a-z-]#)*=01;34=0=01'
# Menu colours = the same LS_COLORS as `ls`, plus the highlighted selection
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS} 'ma=48;5;252;1'

# compinit: fast path (-C, no security scan) when the dump is < 24 h old,
# full check otherwise; the dump is byte-compiled for faster loading.
autoload -Uz compinit
() {
  local dump=$ZSH_COMPDUMP
  if [[ -n $dump(#qN.mh-24) ]]; then
    compinit -C -d "$dump"
  else
    compinit -i -d "$dump" && touch "$dump"
  fi
  [[ -s $dump && ( ! -s $dump.zwc || $dump -nt $dump.zwc ) ]] && zcompile -R -- "$dump.zwc" "$dump"
}

################
# Functions
################
source "$ZDOTDIR/zffs"
source "$ZDOTDIR/zfgit"
source "$ZDOTDIR/zfssh"
source "$ZDOTDIR/zloadenv"

# Coloured man pages (same colours as Oh My Zsh's colored-man-pages)
man() {
  LESS_TERMCAP_mb=$'\e[1;31m' LESS_TERMCAP_md=$'\e[1;31m' LESS_TERMCAP_me=$'\e[0m' \
  LESS_TERMCAP_so=$'\e[1;33;44m' LESS_TERMCAP_se=$'\e[0m' \
  LESS_TERMCAP_us=$'\e[1;32m' LESS_TERMCAP_ue=$'\e[0m' \
  GROFF_NO_SGR=1 command man "$@"
}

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

# TERM is NOT forced here: Ghostty sets TERM=xterm-ghostty, and its ssh-env
# shell-integration feature uses xterm-256color for SSH sessions automatically.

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

# Autosuggestion ghost text — medium-light gray, visible but clearly secondary
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#9A989E"
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=200      # no suggestions for huge pasted commands
ZSH_HIGHLIGHT_MAXLENGTH=1000             # keep long pastes responsive

# --- External plugins (Homebrew; skipped if not installed) ---
() {
  local share=${${commands[brew]:-/opt/homebrew/bin/brew}:h:h}/share
  [[ -r $share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
    source "$share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  # Syntax highlighting must be the last plugin sourced
  [[ -r $share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
    source "$share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
}

# Prompt: starship init script cached; regenerated when starship is upgraded
if (( $+commands[starship] )); then
  if [[ ! -s $_zcache/starship.zsh || $commands[starship] -nt $_zcache/starship.zsh ]]; then
    starship init zsh --print-full-init >| "$_zcache/starship.zsh"
  fi
  source "$_zcache/starship.zsh"
fi

# Machine-specific overrides (not tracked)
[[ -f "${ZDOTDIR}/zlocal" ]] && source "${ZDOTDIR}/zlocal"
