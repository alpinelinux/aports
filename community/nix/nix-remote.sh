# The Alpine nix package uses the multi-user setup.
# For this purpose, nix-daemon needs be started via OpenRC.
# This file tells nix to use nix-daemon for unprivileged users.
#
# See https://nix.dev/manual/nix/stable/installation/multi-user.html#running-the-daemon
export NIX_REMOTE=daemon
