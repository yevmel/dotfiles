#!/usr/bin/env bash

# resolve the dotfiles root from this script's location, so it works standalone too
DOTFILES=$(cd "$(dirname "$0")/.." && pwd)

# appends the hook block on stdin to hooks.toml, unless a hook with that name exists already
append_hook_once() {
    _hooks="${VIBE_HOME:-$HOME/.vibe}/hooks.toml"
    mkdir -p "$(dirname "$_hooks")"
    touch "$_hooks"
    if grep -q "name = \"$1\"" "$_hooks"; then
        cat > /dev/null
    else
        cat >> "$_hooks"
    fi
}

append_hook_once ntfy-done <<EOF
[[hooks]]
name = "ntfy-done"
type = "notification"
match = "turn_completed"
command = "$DOTFILES/vibe/ntfy-done.sh"
description = "Post to ntfy.sh when the agent finishes a turn"

EOF

append_hook_once ntfy-waiting <<EOF
[[hooks]]
name = "ntfy-waiting"
type = "notification"
match = "re:approval_requested|question_asked"
command = "$DOTFILES/vibe/ntfy-waiting.sh"
description = "Post to ntfy.sh when Vibe waits for approval or an answer"

EOF
