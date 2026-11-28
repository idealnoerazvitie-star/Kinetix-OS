#!/usr/bin/env bash
set -Eeuo pipefail
USER_HOME="${HOME:?HOME must be set for the logged-in user}"
CONFIG_HOME="${XDG_CONFIG_HOME:-$USER_HOME/.config}"
STATE_DIR="$CONFIG_HOME/kinetix"
STATE_FILE="$STATE_DIR/firstboot.done"
ALIAS_FILE="$USER_HOME/.bashrc"
ALIAS_BEGIN="# >>> Kinetix OS aliases >>>"

umask 077
mkdir -p "$STATE_DIR"
[[ -e "$STATE_FILE" ]] && exit 0

if [[ ! -e "$STATE_DIR/profile.conf" ]]; then
  profile_tmp="$(mktemp "$STATE_DIR/profile.conf.XXXXXX")"
  cat > "$profile_tmp" <<'EOF'
PROFILE=default
THEME=kinetix
TERMINAL=konsole
SHELL_PROMPT=default
EOF
  mv -- "$profile_tmp" "$STATE_DIR/profile.conf"
fi

[[ -f "$ALIAS_FILE" ]] || touch "$ALIAS_FILE"
if ! grep -Fq "$ALIAS_BEGIN" "$ALIAS_FILE"; then
  cat >> "$ALIAS_FILE" <<'EOF'

# >>> Kinetix OS aliases >>>
alias ll='ls -la'
alias la='ls -A'
alias update='sudo apt update && sudo apt upgrade'
alias clean='sudo apt autoremove --purge'
alias search='grep -R --color=auto'
# <<< Kinetix OS aliases <<<
EOF
fi

# First-login wizard is optional; a missing GUI must never block login.
if command -v kdialog >/dev/null 2>&1 && command -v kinetix-control-centre >/dev/null 2>&1; then
  if kdialog --title "Welcome to Kinetix OS" --yesno "Welcome! Would you like to configure your hostname, time zone, network, SSH and hardware now? You can reopen Kinetix Control Centre from the application menu at any time."; then
    kinetix-control-centre || true
  fi
fi

if command -v notify-send >/dev/null 2>&1; then
  notify-send "Kinetix OS" "Welcome! Your desktop is ready." >/dev/null 2>&1 || true
fi
touch "$STATE_FILE"
printf 'Kinetix first-login setup completed.\n'
