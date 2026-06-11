#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -ne 0 ]]; then
  echo "Run as root: sudo ./uninstall.sh" >&2
  exit 1
fi

rm -f /var/lib/ally-x-cpu-cap-refresh/refresh-cpu-cap.sh
rmdir /var/lib/ally-x-cpu-cap-refresh 2>/dev/null || true

rm -f /etc/systemd/system/refresh-cpu-cap-after-power-change.service
rm -f /etc/udev/rules.d/99-refresh-cpu-cap-on-power.rules

# Runtime lock file.
rm -f /run/refresh-cpu-cap.lock

systemctl daemon-reload
udevadm control --reload-rules

echo "Uninstalled."
