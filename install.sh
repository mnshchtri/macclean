#!/bin/bash
# Install macclean by linking it into ~/.local/bin (edits in this repo take effect immediately).
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
BIN="${1:-$HOME/.local/bin}"
mkdir -p "$BIN"
chmod +x "$DIR/macclean"
ln -sf "$DIR/macclean" "$BIN/macclean"
echo "Linked $BIN/macclean -> $DIR/macclean"
case ":$PATH:" in *":$BIN:"*) ;; *) echo "Note: $BIN is not on your PATH. Add it to ~/.zshrc:  export PATH=\"$BIN:\$PATH\"" ;; esac
echo "Optional tab completion — add to ~/.zshrc:  eval \"\$(macclean completion zsh)\""
