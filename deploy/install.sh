#!/usr/bin/env bash
# EptaPrint installer for Raspberry Pi OS Lite (Bookworm, Python 3.11+).
# Usage: sudo ./deploy/install.sh [install-user]
set -euo pipefail

USER_NAME="${1:-${SUDO_USER:-pi}}"
HOME_DIR="$(getent passwd "$USER_NAME" | cut -d: -f6)"
APP_DIR="$HOME_DIR/EptaPrint"
SRC_DIR="$(cd "$(dirname "$0")/.." && pwd)"

apt-get update
apt-get install -y python3 python3-venv python3-dev build-essential libffi-dev libssl-dev

# Pi Zero (armv6) swaps heavily while compiling wheels; make sure we have some swap.
if [ "$(awk '/SwapTotal/ {print $2}' /proc/meminfo)" -lt 512000 ]; then
    echo "Low swap detected; set CONF_SWAPSIZE=512 in /etc/dphys-swapfile for the build." >&2
fi

sudo -u "$USER_NAME" python3 -m venv "$APP_DIR/venv"
# piwheels is preconfigured on Raspberry Pi OS and provides prebuilt armv6/armv7 wheels.
sudo -u "$USER_NAME" "$APP_DIR/venv/bin/pip" install --upgrade pip wheel
sudo -u "$USER_NAME" "$APP_DIR/venv/bin/pip" install "$SRC_DIR"

# Low-memory defaults, only written if no config exists yet.
BASEDIR="$HOME_DIR/.octoprint"
if [ ! -f "$BASEDIR/config.yaml" ]; then
    sudo -u "$USER_NAME" mkdir -p "$BASEDIR"
    sudo -u "$USER_NAME" cp "$SRC_DIR/deploy/config.yaml" "$BASEDIR/config.yaml"
fi

sed -e "s|@USER@|$USER_NAME|g" -e "s|@APP_DIR@|$APP_DIR|g" \
    "$SRC_DIR/deploy/eptaprint.service" > /etc/systemd/system/eptaprint.service
usermod -aG dialout "$USER_NAME"
systemctl daemon-reload
systemctl enable --now eptaprint
echo "EptaPrint running on http://$(hostname).local:5000"
