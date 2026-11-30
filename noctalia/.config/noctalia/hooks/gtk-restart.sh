#!/usr/bin/env bash
# Noctalia colors_changed hook. GTK3 reads gtk.css once at startup, so
# long-lived GTK processes keep the old palette until they restart.
# The file-chooser portal (Firefox and Flatpak save dialogs) is restarted;
# the Thunar daemon is restarted only when no Thunar window is open,
# because `thunar --quit` closes every window.
set -euo pipefail

systemctl --user try-restart xdg-desktop-portal-gtk.service >/dev/null 2>&1 || true

pgrep -x thunar >/dev/null 2>&1 || exit 0
if command -v swaymsg >/dev/null 2>&1 \
  && swaymsg -t get_tree 2>/dev/null | grep -q '"app_id": "thunar"'; then
  exit 0
fi
thunar --quit >/dev/null 2>&1 || true
sleep 1
setsid -f thunar --daemon >/dev/null 2>&1 < /dev/null
