#!/usr/bin/env bash
# Personal Cloud + Router Install Script
# Run on a fresh Ubuntu/Debian system or OPNsense shell
# Usage: ./install.sh [router|cloud|both] [--harden-ssh]

set -euo pipefail

MODE="both"
HARDEN_SSH=false

for arg in "$@"; do
  case "$arg" in
    router|cloud|both)
      MODE="$arg"
      ;;
    --harden-ssh)
      HARDEN_SSH=true
      ;;
    -h|--help)
      echo "Usage: $0 [router|cloud|both] [--harden-ssh]"
      echo "  --harden-ssh  Disable SSH password auth ONLY if a non-empty authorized_keys file is verified"
      exit 0
      ;;
    *)
      echo "Unknown argument: $arg" >&2
      echo "Usage: $0 [router|cloud|both] [--harden-ssh]" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "============================================"
echo "  Personal Cloud + Router Install Script"
echo "  Mode: $MODE"
echo "============================================"

# --- Check if running as root ---
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root: sudo $0 $MODE"
  exit 1
fi

# --- Router/Firewall Setup ---
if [[ "$MODE" == "router" || "$MODE" == "both" ]]; then
  echo ""
  echo "[1/4] Router/Firewall setup..."
  echo "  - Download OPNsense from https://opnsense.org/"
  echo "  - Flash ISO to USB drive"
  echo "  - Boot from USB and install"
  echo "  - This script cannot install OPNsense automatically"
  echo "  - After OPNsense install, configure:"
  echo "    * WAN interface (DHCP from ISP modem)"
  echo "    * LAN interface (static IP, e.g. 192.168.1.1)"
  echo "    * Enable DHCP server on LAN"
  echo "    * Install plugins: wireguard, adguardhome, suricata"
  echo ""
fi

# --- Docker Cloud Setup ---
if [[ "$MODE" == "cloud" || "$MODE" == "both" ]]; then
  echo ""
  echo "[2/4] Installing Docker..."

  if command -v apt-get &>/dev/null; then
    apt-get update -y
    apt-get install -y curl git
    curl -fsSL https://get.docker.com | sh
    systemctl enable docker
    systemctl start docker
  elif command -v dnf &>/dev/null; then
    dnf install -y docker
    systemctl enable docker
    systemctl start docker
  else
    echo "  Unsupported OS. Install Docker manually: https://docs.docker.com/engine/install/"
  fi

  # Install docker-compose plugin if not available
  if ! docker compose version &>/dev/null; then
    apt-get install -y docker-compose-plugin 2>/dev/null || true
  fi

  echo ""
  echo "[3/4] Deploying Docker Compose stack..."

  COMPOSE_FILE="$SCRIPT_DIR/../compose/docker-compose.yml"
  if [ -f "$COMPOSE_FILE" ]; then
    echo "  Copy compose/.env.example to compose/.env and set strong passwords"
    echo "  Then run: docker compose -f $COMPOSE_FILE up -d"
  else
    echo "  Docker compose file not found at $COMPOSE_FILE"
  fi
fi

# --- SSH Key Hardening (opt-in and lockout-safe) ---
has_valid_authorized_keys() {
  local key_file=""
  local sudo_home=""

  if [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != "root" ]; then
    sudo_home="$(getent passwd "$SUDO_USER" 2>/dev/null | cut -d: -f6 || true)"
    if [ -n "$sudo_home" ] && [ -s "$sudo_home/.ssh/authorized_keys" ] && \
       grep -Eq '^(ssh-|ecdsa-|sk-)' "$sudo_home/.ssh/authorized_keys"; then
      return 0
    fi
  fi

  key_file="/root/.ssh/authorized_keys"
  if [ -s "$key_file" ] && grep -Eq '^(ssh-|ecdsa-|sk-)' "$key_file"; then
    return 0
  fi

  return 1
}

echo ""
echo "[4/4] SSH hardening..."

SSH_CONFIG="/etc/ssh/sshd_config"
if [ "$HARDEN_SSH" = true ]; then
  if ! has_valid_authorized_keys; then
    echo "  [WARN] Refusing to disable SSH password auth: no non-empty authorized_keys found."
    echo "         Run 'ssh-copy-id user@<server-ip>' and verify key login first, then re-run with --harden-ssh."
  elif [ -f "$SSH_CONFIG" ]; then
    sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' "$SSH_CONFIG"
    sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin prohibit-password/' "$SSH_CONFIG"
    systemctl restart sshd 2>/dev/null || systemctl restart ssh 2>/dev/null || true
    echo "  - Verified authorized_keys; password authentication disabled"
    echo "  - Root login limited to key-based only"
  fi
else
  echo "  - Skipped disabling SSH password auth to prevent remote lockout."
  echo "  - First run 'ssh-copy-id user@<server-ip>' and confirm key login in a new terminal,"
  echo "    then re-run: sudo $0 $MODE --harden-ssh"
fi

echo ""
echo "============================================"
echo "  Setup complete!"
echo ""
echo "  Next steps:"
echo "  1. Copy your SSH key: ssh-copy-id user@<server-ip>"
echo "  2. Verify SSH key login, then run: sudo $0 $MODE --harden-ssh"
echo "  3. Copy compose/.env.example to compose/.env and set strong passwords"
echo "  4. Deploy: docker compose -f compose/docker-compose.yml up -d"
echo "  5. Configure Caddy reverse proxy (compose/caddy/Caddyfile)"
echo "  6. Set up AdGuard Home at http://<server-ip>:3000"
echo "  7. Configure WireGuard VPN in OPNsense"
echo ""
echo "  Docs: docs/ folder in this repo"
echo "============================================"
