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
  local url="$2"
  local response
  response=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "http://$SERVER:$url" 2>/dev/null || echo "000")
  if [ "$response" = "000" ]; then
    echo "  [DOWN]  $name (http://$SERVER:$url)"
  elif [ "$response" -ge 200 ] && [ "$response" -lt 400 ]; then
    echo "  [UP]    $name (http://$SERVER:$url) - HTTP $response"
  else
    echo "  [WARN]  $name (http://$SERVER:$url) - HTTP $response"
  fi
}

echo "Service Status:"
echo ""
check_service "Portainer" "9443"
check_service "AdGuard Home" "3000"
check_service "Nextcloud" "8080"
check_service "Jellyfin" "8096"
check_service "Audiobookshelf" "13378"
check_service "Code Server" "8443"
check_service "Gitea" "3000"
check_service "Home Assistant" "8123"
check_service "Uptime Kuma" "3001"
check_service "SearXNG" "8888"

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
