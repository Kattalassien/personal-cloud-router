#!/usr/bin/env bash
# Health check script for personal cloud services
# Usage: ./healthcheck.sh [server-ip]

SERVER="${1:-localhost}"

echo "============================================"
echo "  Personal Cloud Health Check"
echo "  Server: $SERVER"
echo "============================================"
echo ""

check_service() {
  local name="$1"
  local port="$2"
  local scheme="${3:-http}"
  local target="${scheme}://${SERVER}:${port}"
  local curl_opts=(-s -o /dev/null -w "%{http_code}" --max-time 5)
  if [ "$scheme" = "https" ]; then
    curl_opts+=(-k)
  fi
  local response
  response=$(curl "${curl_opts[@]}" "$target" 2>/dev/null || echo "000")
  if [ "$response" = "000" ]; then
    echo "  [DOWN]  $name ($target)"
  elif [ "$response" -ge 200 ] && [ "$response" -lt 400 ]; then
    echo "  [UP]    $name ($target) - HTTP $response"
  else
    echo "  [WARN]  $name ($target) - HTTP $response"
  fi
}

echo "Service Status:"
echo ""
# Nextcloud and Vaultwarden stay internal on the Docker network and are reached via Caddy.
check_service "Caddy (Reverse Proxy)" "80" "http"
check_service "Portainer" "9443" "https"
check_service "AdGuard Home" "3000" "http"
check_service "Jellyfin" "8096" "http"
check_service "Audiobookshelf" "13378" "http"
check_service "Code Server" "8443" "http"
check_service "Gitea" "3002" "http"
check_service "Home Assistant" "8123" "http"
check_service "Uptime Kuma" "3001" "http"
check_service "SearXNG" "8888" "http"

echo ""

# Check Docker containers if running locally
if [ "$SERVER" = "localhost" ]; then
  echo "Docker Container Status:"
  if command -v docker &>/dev/null; then
    docker ps --format "  {{.Names}}: {{.Status}}" 2>/dev/null || echo "  Unable to list containers"
  else
    echo "  Docker not installed on this machine"
  fi
fi

echo ""

# Check disk space
echo "Disk Space:"
df -h / | tail -1 | awk '{print "  Total: "$2"  Used: "$3"  Free: "$4"  Usage: "$5}'

echo ""

# Check memory
echo "Memory:"
free -h | grep Mem | awk '{print "  Total: "$2"  Used: "$3"  Free: "$4}'

echo ""
echo "============================================"
