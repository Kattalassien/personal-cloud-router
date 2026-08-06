#!/usr/bin/env bash
# Personal Cloud + Router Install Script
# Run on a fresh Ubuntu/Debian system or OPNsense shell
# Usage: ./install.sh [router|cloud|both]

set -euo pipefail

MODE="${1:-both}"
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
  echo "    * WAN interface (DHCP from Spectrum modem)"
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
  
  # Install docker-compose plugin
  if ! command -v docker compose &>/dev/null; then
    apt-get install -y docker-compose-plugin 2>/dev/null || true
  fi
  
  echo ""
  echo "[3/4] Deploying Docker Compose stack..."
  
  COMPOSE_FILE="$SCRIPT_DIR/../compose/docker-compose.yml"
  if [ -f "$COMPOSE_FILE" ]; then
    echo "  Edit $COMPOSE_FILE to set passwords and volumes"
    echo "  Then run: docker compose -f $COMPOSE_FILE up -d"
  else
    echo "  Docker compose file not found at $COMPOSE_FILE"
  fi
fi

# --- SSH Key Setup ---
echo ""
echo "[4/4] SSH hardening..."

# Disable password auth
SSH_CONFIG="/etc/ssh/sshd_config"
if [ -f "$SSH_CONFIG" ]; then
  sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' "$SSH_CONFIG"
  sed -i 's/#PermitRootLogin.*/PermitRootLogin prohibit-password/' "$SSH_CONFIG"
  systemctl restart sshd 2>/dev/null || systemctl restart ssh 2>/dev/null || true
  echo "  - Password authentication disabled"
  echo "  - Root login limited to key-based only"
fi

echo ""
echo "============================================"
echo "  Setup complete!"
echo ""
echo "  Next steps:"
echo "  1. Copy your SSH key: ssh-copy-id user@<server-ip>"
echo "  2. Edit compose/docker-compose.yml with your passwords"
echo "  3. Deploy: docker compose up -d"
echo "  4. Configure Caddy reverse proxy (compose/caddy/Caddyfile)"
echo "  5. Set up AdGuard Home at http://<server-ip>:3000"
echo "  6. Configure WireGuard VPN in OPNsense"
echo ""
echo "  Docs: docs/ folder in this repo"
echo "============================================"
