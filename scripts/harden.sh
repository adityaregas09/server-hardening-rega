#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Harap jalankan skrip ini dengan sudo atau sebagai root."
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[*] Menjalankan update & upgrade paket..."
apt-get update -y && apt-get upgrade -y
apt-get install -y unattended-upgrades

bash "$SCRIPT_DIR/ssh-harden.sh"
bash "$SCRIPT_DIR/firewall-setup.sh"

echo "[+] Hardening selesai! Menjalankan audit ulang..."
bash "$SCRIPT_DIR/audit.sh"
