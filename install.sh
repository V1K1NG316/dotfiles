#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Linking dotfiles from $DOTFILES ..."

mkdir -p ~/.config/alacritty
ln -sf "$DOTFILES/alacritty/alacritty.toml" ~/.config/alacritty/alacritty.toml

mkdir -p ~/.config/fish
ln -sf "$DOTFILES/fish/config.fish" ~/.config/fish/config.fish

mkdir -p ~/.config/fastfetch
ln -sf "$DOTFILES/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc

ln -sf "$DOTFILES/git/config" ~/.gitconfig

mkdir -p ~/.local/share/color-schemes
ln -sf "$DOTFILES/kde/OpForResistance.colors" ~/.local/share/color-schemes/OpForResistance.colors

mkdir -p ~/.config/mozilla/firefox/wuzmvy8x.default-release/chrome
ln -sf "$DOTFILES/firefox/chrome/userChrome.css" ~/.config/mozilla/firefox/wuzmvy8x.default-release/chrome/userChrome.css

echo "Done. Dotfiles linked."