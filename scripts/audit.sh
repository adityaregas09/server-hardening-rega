#!/usr/bin/env bash
set -euo pipefail

PASS="\e[32m[PASS]\e[0m"
FAIL="\e[31m[FAIL]\e[0m"

echo "=== Linux Server Security Audit ==="

# 1. Cek PermitRootLogin
if grep -Eq "^\s*PermitRootLogin\s+no" /etc/ssh/sshd_config; then
  echo -e "$PASS SSH Root login dinonaktifkan"
else
  echo -e "$FAIL SSH Root login masih aktif / default"
fi

# 2. Cek PasswordAuthentication
if grep -Eq "^\s*PasswordAuthentication\s+no" /etc/ssh/sshd_config; then
  echo -e "$PASS SSH Password authentication dinonaktifkan"
else
  echo -e "$FAIL SSH Password authentication masih aktif"
fi

# 3. Cek Status UFW
if command -v ufw >/dev/null && ufw status | grep -q "Status: active"; then
  echo -e "$PASS UFW Firewall aktif"
else
  echo -e "$FAIL UFW Firewall tidak aktif"
fi

# 4. Cek Status Fail2ban
if systemctl is-active --quiet fail2ban; then
  echo -e "$PASS Fail2ban aktif"
else
  echo -e "$FAIL Fail2ban tidak aktif"
fi
