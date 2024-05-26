#!/bin/sh

envsubst < "$SSHDOTDIR/sshconfig.template" > "$SSHDOTDIR/sshconfig"
