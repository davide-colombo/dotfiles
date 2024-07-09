# .bash_profile

# Get the aliases and functions
if [ -f ~/.bashrc ]; then
	. ~/.bashrc
fi

# User specific environment and startup programs

# Locale settings
export LANG=en_US.UTF-8

# Bash history variables
export HISTSIZE=10000
export SAVEHIST=10000

# Colors for ls command
export LS_COLORS="di=1;35:fi=0;92:or=5;31"

# Less command options
export LESS="--use-color -N -R -J --line-num-width 2 --tilde -DNG"

