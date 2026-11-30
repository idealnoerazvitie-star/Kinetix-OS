#!/usr/bin/env bash
set -Eeuo pipefail

desktop="${XDG_CURRENT_DESKTOP:-unknown}"
desktop_lc="${desktop,,}"

case "$desktop_lc" in
  *xfce*)
    command -v xfdesktop-settings >/dev/null 2>&1 || {
      echo "Xfce desktop settings are not installed." >&2
      exit 1
    }
    exec xfdesktop-settings
    ;;
  *lxqt*)
    command -v pcmanfm-qt >/dev/null 2>&1 || {
      echo "PCManFM-Qt desktop preferences are not installed." >&2
      exit 1
    }
    exec pcmanfm-qt --desktop-pref
    ;;
esac

if ! command -v plasma-apply-wallpaperimage >/dev/null 2>&1; then
  if command -v systemsettings >/dev/null 2>&1; then
    exec systemsettings kcm_wallpaper
  fi
  echo "No supported wallpaper settings utility is installed for this desktop." >&2
  exit 1
fi

if command -v kdialog >/dev/null 2>&1; then
  selected="$(kdialog --title "Choose desktop wallpaper" --getopenfilename "${HOME:-$PWD}/Pictures" "Images (*.png *.jpg *.jpeg *.webp *.bmp *.avif *.svg)")" || exit 0
elif command -v zenity >/dev/null 2>&1; then
  selected="$(zenity --file-selection --title="Choose desktop wallpaper" --file-filter="Images | *.png *.jpg *.jpeg *.webp *.bmp *.avif *.svg")" || exit 0
else
  echo "Install KDialog or Zenity to choose a wallpaper." >&2
  exit 1
fi

[[ -n "$selected" && -f "$selected" ]] || exit 0
plasma-apply-wallpaperimage "$selected"
command -v notify-send >/dev/null 2>&1 && notify-send "Kinetix Wallpaper" "Desktop wallpaper updated." || true
