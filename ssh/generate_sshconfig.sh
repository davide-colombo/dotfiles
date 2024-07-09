#!/bin/sh

# Function to read a variable from the ssh.env file
read_var() {
    grep "^$1=" "$SSHDOTDIR/ssh.env" | cut -d '=' -f2-
}

# Read variables from the ssh.env file
GITHUB_IDENTITY_FILE=$(read_var GITHUB_IDENTITY_FILE)
NIRV2_HOSTNAME=$(read_var NIRV2_HOSTNAME)
NIRV2_USER=$(read_var NIRV2_USER)
NIRV2_PORT=$(read_var NIRV2_PORT)
NIRV2_IDENTITY_FILE=$(read_var NIRV2_IDENTITY_FILE)
EOS_HOSTNAME=$(read_var EOS_HOSTNAME)
EOS_USER=$(read_var EOS_USER)
EOS_PORT=$(read_var EOS_PORT)

# Substitute the placeholders manually in the template
sed -e "s|__GITHUB_IDENTITY_FILE__|$GITHUB_IDENTITY_FILE|g" \
    -e "s|__NIRV2_HOSTNAME__|$NIRV2_HOSTNAME|g" \
    -e "s|__NIRV2_USER__|$NIRV2_USER|g" \
    -e "s|__NIRV2_PORT__|$NIRV2_PORT|g" \
    -e "s|__NIRV2_IDENTITY_FILE__|$NIRV2_IDENTITY_FILE|g" \
    -e "s|__EOS_HOSTNAME__|$EOS_HOSTNAME|g" \
    -e "s|__EOS_USER__|$EOS_USER|g" \
    -e "s|__EOS_PORT__|$EOS_PORT|g" \
    "$SSHDOTDIR/sshconfig.template" > "$SSHDOTDIR/sshconfig"

