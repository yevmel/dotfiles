# dotfiles

a set of individual config files.

## setup dotfiles

    ./install.sh

## agent notifications

The Pi and Vibe notifications are sent through [ntfy.sh](https://ntfy.sh). Set the topic in your shell environment:

    export NTFY_AGENT_TOPIC=<your-topic>

Without it, no notifications are sent. Pick a hard-to-guess name, since anyone who knows the topic can read it.
