#!/bin/sh
# Containers only (see .chezmoiignore): runs unattended while the dev container is set up,
# so no prompts, and tools go to ~/.local/bin (on PATH in .zshrc) instead of needing sudo.
set -eu

mkdir -p "$HOME/.local/bin"

# Download a URL to stdout with curl or wget, whichever the image has.
fetch() {
    if command -v curl >/dev/null 2>&1; then curl -fsSL "$1"; else wget -qO- "$1"; fi
}

# starship (prompt)
if ! command -v starship >/dev/null 2>&1; then
    fetch https://starship.rs/install.sh | sh -s -- -y -b "$HOME/.local/bin"
fi
