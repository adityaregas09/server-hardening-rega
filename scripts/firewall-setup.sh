#!/usr/bin/env bash
set -euo pipefail

apt-get update -y
apt-get install -y ufw fail2ban

# Konfigurasi UFW
ufw default deny incoming
ufw default allow outgoing
ufw allow OpenSSH
ufw --force enable

# Konfigurasi dasar Fail2ban untuk SSH
cat <<EOF > /etc/fail2ban/jail.local
[sshd]
enabled = true
port = ssh
maxretry = 3
bantime = 1h
findtime = 10m
EOF

systemctl enable --now fail2ban
echo "[+] UFW & Fail2ban selesai dikonfigurasi."
