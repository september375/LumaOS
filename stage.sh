#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
dest=${1:?supply filesystem root}
base="$dest/usr/local/share/luma"
install -d "$base" "$dest/usr/local/bin" "$dest/usr/share/xsessions" "$dest/usr/local/share/applications"
install -m644 desktop/{*.tint2rc,*.rasi,*.conf,openbox.xml,tide.jpg,dock-*.desktop} "$base/"
install -m755 desktop/session "$dest/usr/local/bin/luma-session"
install -m755 desktop/apps "$dest/usr/local/bin/luma-apps"
install -m644 desktop/luma.desktop "$dest/usr/share/xsessions/luma.desktop"
install -m644 desktop/logout.desktop "$dest/usr/local/share/applications/luma-logout.desktop"
