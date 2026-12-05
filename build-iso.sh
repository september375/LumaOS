#!/bin/bash
set -euo pipefail
src=$(cd -- "$(dirname -- "$0")" && pwd)
source /etc/os-release
[[ $EUID == 0 && ${VERSION_CODENAME:-} == trixie && $(dpkg --print-architecture) == amd64 ]] || { echo 'Use a Debian 13 amd64 build host with sudo.'; exit 1; }
command -v lb >/dev/null
mkdir -p "$src/out"
work=$(mktemp -d -p "${LUMA_BUILD_PARENT:-/var/tmp}" luma-build.XXXXXXXX)
echo "Build workspace: $work"
cd "$work"
lb config --mode debian --system live --distribution trixie --architectures amd64 \
  --binary-images iso-hybrid --debian-installer none --archive-areas 'main contrib non-free-firmware' \
  --bootappend-live 'boot=live components username=luma hostname=luma' \
  --iso-volume LumaOS
cp "$src/packages" config/package-lists/luma.list.chroot
printf '%s\n' live-boot live-config live-config-systemd firmware-realtek firmware-iwlwifi firmware-atheros >> config/package-lists/luma.list.chroot
root="$work/config/includes.chroot"
bash "$src/stage.sh" "$root"
test -x "$root/usr/local/bin/luma-session"
test -s "$root/usr/share/xsessions/luma.desktop"
mkdir -p "$root/etc/lightdm/lightdm.conf.d" "$root/etc/live/config.conf.d"
printf '%s\n' 'LIVE_USERNAME=luma' 'LIVE_HOSTNAME=luma' 'LIVE_X_SESSION_MANAGER=/usr/local/bin/luma-session' > "$root/etc/live/config.conf.d/99-luma.conf"
cat > "$root/etc/lightdm/lightdm.conf.d/99-luma.conf" <<'CFG'
[Seat:*]
user-session=luma
autologin-session=luma
autologin-user=luma
autologin-user-timeout=0
CFG
lb build
install -m644 live-image-amd64.hybrid.iso "$src/out/LumaOS-amd64.iso"
cd "$src/out"
sha256sum LumaOS-amd64.iso > SHA256SUMS
echo "Built $src/out/LumaOS-amd64.iso"
