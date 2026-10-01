########
# Locale
########
export LANG=en_US.UTF-8

##################
# Homebrew opts
##################
export HOMEBREW_NO_INSTALL_CLEANUP=1
export HOMEBREW_NO_ENV_HINTS=1
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_INSECURE_REDIRECT=1

##############
# Pagers
##############
export LESS="--use-color -N -R -J --line-num-width 2 --tilde -DNG"
export PAGER=less

###########################################
# PATH (after macOS path_helper has run)
###########################################
source "$ZDOTDIR/zpath"
