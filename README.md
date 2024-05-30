# Dotfiles Repository

This repository contains configuration files for various command line tools:

1. git
2. ssh
3. zsh
4. bat
5. nano

## Step 1: Cloning the Repository

1. Create a directory under `$HOME` called `dotfiles`:

    ```sh
    mkdir -p $HOME/dotfiles
    ```

2. Change to the `dotfiles` directory:

    ```sh
    cd $HOME/dotfiles
    ```

3. Clone the repository:

    ```sh
    git clone <repository-url>
    ```

## Step 2: Manual Changes

To update the location of zsh history files, comment out the following lines in `/etc/zshrc`:

```sh
# HISTFILE=${ZDOTDIR:-$HOME}/.zsh_history
# HISTSIZE=2000
# SAVEHIST=1000
```

## Step 3: Setup Environment Files

Each subdirectory within the `dotfiles` directory corresponds to a specific command line tool. These tools often allow custom configurations.

For tools requiring sensitive information, setup a `.env` file. Each such tool's directory contains a `<toolname>.env.sample` file. Follow these steps:

1. Copy the sample file:

    ```sh
    cp <toolname>.env.sample <toolname>.env
    ```

2. Replace placeholder values with your actual sensitive information in the copied file.

### Git Configuration

1. Navigate to the `dotfiles/git` directory. There is a `git.env.sample` file containing the following variables:

    ```plaintext
    export GIT_USER_NAME="Your Name"
    export GIT_USER_EMAIL="Your Email"
    ```

2. Create a `git.env` file in the same directory and replace the placeholders with your actual username and email.

    ```sh
    cp git.env.sample git.env
    ```

3. Edit the `git.env` file:

    ```sh
    nano git.env
    ```

4. These values will be used in the global git configuration file.

### SSH Configuration

1. Navigate to the `dotfiles/ssh` directory. There is a `ssh.env.sample` file containing variables for GitHub and Nirv2 hosts:

    ```plaintext
    # GitHub host
    export SSH_GITHUB_IDENTITY_FILE="<path to your GitHub identity file>"

    # Nirv2 host
    export SSH_NIRV2_HOSTNAME="<hostname>"
    export SSH_NIRV2_USER="<username>"
    export SSH_NIRV2_PORT="<port>"
    export SSH_NIRV2_IDENTITY_FILE="<path to your Nirv2 private key>"
    ```

2. Create a `ssh.env` file in the same directory and replace placeholders with your actual values.

    ```sh
    cp ssh.env.sample ssh.env
    ```

3. Edit the `ssh.env` file:

    ```sh
    nano ssh.env
    ```

### SSH Config Template File

Since shell variables are not expanded in the `sshconfig` file, a template file is provided. A custom script called `~/dotfiles/ssh/generate_sshconfig.sh` is run in the `~/dotfiles/zsh/zshrc` file to generate the `~/dotfiles/ssh/sshconfig` file _after_ loading the ssh environment variables.

## Step 4: Create Symbolic Links

To make the configuration files effective, create symbolic links:

1. For zsh:

    ```sh
    ln -s $HOME/dotfiles/zsh/zshenv $HOME/.zshenv
    ```

2. For git:

    ```sh
    ln -s $HOME/dotfiles/git/gitconfig $HOME/.gitconfig
    ```

3. For ssh:

    ```sh
    ln -s $HOME/dotfiles/ssh/sshconfig $HOME/.ssh/config
    ```

4. For nano:

	```sh
	ln -s $HOME/dotfiles/nano/nanorc $HOME/.nanorc
	```

5. For dircolors:

	```sh
	ln -s $HOME/dotfiles/dircolors/database $HOME/.dircolors
	```

