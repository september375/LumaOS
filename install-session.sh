#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
source /etc/os-release
[[ ${VERSION_CODENAME:-} == trixie && $EUID == 0 ]] || { echo 'Run with sudo on Debian 13 (trixie).'; exit 1; }
# Keep the existing login manager and networking configuration.
mapfile -t deps < <(grep -vxE 'lightdm|lightdm-gtk-greeter|network-manager|network-manager-gnome|pipewire-audio|wireplumber|sudo' packages)
apt-get update
apt-get install "${deps[@]}"
bash stage.sh /
echo 'Select Luma Glass in your login screen, or run startx /usr/local/bin/luma-session from a free local text console.'
