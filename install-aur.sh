#!/usr/bin/env bash
# AUR packages, kept out of mise.toml since mise doesn't show a PKGBUILD for review.
set -euo pipefail

if ! command -v paru >/dev/null; then
    sudo pacman -S --needed git base-devel
    dir=$(mktemp -d)
    git clone https://aur.archlinux.org/paru-bin.git "$dir"
    less "$dir/PKGBUILD"
    read -rp "Build and install paru-bin? [y/N] " response
    [[ $response == [Yy] ]] || exit 1
    (cd "$dir" && makepkg -si)
fi

packages=(
    awsvpnclient
    paru-bin
    slack-desktop-wayland
)
case "$(hostnamectl hostname)" in
"burken")
    packages+=(calibre-bin) # The official package lags behind.
    ;;
"toaster")
    packages+=(hyprdynamicmonitors-bin) # Switches monitor config on hotplugging.
    ;;
esac
paru -S --needed "${packages[@]}"

# Not in mise, which fails on a service that isn't installed yet.
if [[ " ${packages[*]} " == *" hyprdynamicmonitors-bin "* ]]; then
    systemctl --user enable hyprdynamicmonitors.service # Starts at the next login.
fi
