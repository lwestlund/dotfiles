#!/usr/bin/env bash
# Sets up a new Arch machine. Safe to run again.
set -euo pipefail
cd "$(dirname "$(readlink -f "$0")")"

host=$(hostnamectl hostname)

# mise needs to know which host this is before it can load the right configs.
if ! grep -qs '^env *=' .miserc.local.toml; then
    if ! grep -q "^$host *=" .miserc.toml; then
        echo "$host has no list in .miserc.toml. Add one and run this again." >&2
        exit 1
    fi
    echo "env = [\"$host\"]" >>.miserc.local.toml
fi
echo "Setting up with $(grep '^env *=' .miserc.local.toml)"

sudo pacman -Syu --needed mise
mise trust --all
mise bootstrap --update

echo "Done. Run ./install-aur.sh for the AUR packages, and then log in again."
