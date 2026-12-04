# LumaOS
A Debian 13 amd64 live system with an original X11 desktop. The curved wallpaper and translucent, rounded panels create the glass effect. Picom uses XRender. There is no real-time refraction or blur. Applications retain their GTK or native appearance.

## Try the desktop on Debian 13
Extract this archive. In the LumaOS folder run:

    sudo bash install-session.sh

Review APT's package changes. Log out, pick **Luma Glass** in the login screen's session chooser, then sign in. Pick your original session to switch back. For systems with no graphical session chooser, log in on a free local text console and run:

    startx /usr/local/bin/luma-session

This path adds a separate X11 session. It uses your current home directory and the machine's existing network and audio services. On the live image, NetworkManager and PipeWire provide these services.

## Build an ISO with GitHub Actions
Put the contents of this folder at the root of your repository, including the hidden .github directory. The workflow must be on the default branch. Under Actions, select **Build LumaOS live ISO**, then **Run workflow**. After a successful run, download and extract **LumaOS-amd64-live**. Attach LumaOS-amd64.iso as a virtual optical disk in a 64-bit Linux VM and select Live at boot. A VM with 2 GB of RAM is a starting point. The live image opens the luma session automatically. Files in the live home disappear on reboot.

## Local ISO build
Use a Debian 13 amd64 machine or VM with internet access and at least 15 GB of available space. Install build dependencies:

    sudo apt update
    sudo apt install live-build debootstrap xorriso isolinux syslinux-common grub-pc-bin grub-efi-amd64-bin mtools dosfstools squashfs-tools ca-certificates
    sudo bash build-iso.sh
    (cd out && sha256sum -c SHA256SUMS)

The build creates a fresh directory under /var/tmp and prints its path. After a successful build you may remove that specific temporary directory to recover space. The ISO and checksum are in out/. This live edition has no disk installer.

## Desktop controls
Click Luma or press Super+Space to search installed apps. The dock opens Files, Firefox, Mousepad, Terminal and Sound. Super+E opens Files. Ctrl+Alt+T opens Terminal. Alt+Tab cycles through open windows. Double-click a title bar to maximize. Alt+right-drag resizes a window. Search for “Log Out of Luma” to leave the session.

## Customize
Edit desktop/top.tint2rc and desktop/dock.tint2rc for the panels, launcher.rasi for search, openbox.xml for shortcuts and window controls, and tide.jpg for the wallpaper. Re-run the session installer and sign in again, or rebuild the ISO to incorporate your edits.
