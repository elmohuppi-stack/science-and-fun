#!/bin/bash
set -euo pipefail

# Deploy von Science & Fun – nach dem Muster von games/deploy.sh.
#
# Voraussetzungen auf dem Server (siehe platform/NEUE-APP.md 4):
#   - /var/www/games ist ein Git-Checkout dieses Repos
#   - nginx-Vhost in sites-available UND Symlink in sites-enabled
#   - Portblock 3161/3162 ist vergeben
#
# Statisches Frontend: keine Datenbank, kein apps-net, keine .env.

APP_SLUG="${APP_SLUG:-science}"
REMOTE_DIR="/var/www/${APP_SLUG}"
REPO_MATCH="science-and-fun"

if [[ "${1:-}" == *"@"* ]]; then
  HOST="$1"
  BRANCH="${2:-main}"
else
  BRANCH="${1:-main}"
  HOST="${2:-${DEPLOY_HOST:-}}"
fi

if [ -z "${HOST:-}" ]; then
  cat <<'USAGE'
Usage: ./deploy.sh [branch] [host]

  ./deploy.sh main elmarhepp
  DEPLOY_HOST=elmarhepp ./deploy.sh
USAGE
  exit 1
fi

echo "🚀 science → $HOST:$REMOTE_DIR (Branch: $BRANCH)"

# Eine Verbindung für alle Prüfungen und den Deploy (platform: Verbindungen bündeln).
ssh -o BatchMode=yes -o ConnectTimeout=10 "$HOST" "
  set -e
  test -d '$REMOTE_DIR/.git' || { echo '❌ $REMOTE_DIR ist kein Git-Checkout – Abbruch.' >&2; exit 1; }
  cd '$REMOTE_DIR'
  case \"\$(git remote get-url origin)\" in
    *'$REPO_MATCH'*) ;;
    *) echo \"❌ origin zeigt auf \$(git remote get-url origin), nicht auf $REPO_MATCH – Abbruch.\" >&2; exit 1 ;;
  esac
  git fetch origin
  git checkout '$BRANCH'
  git pull origin '$BRANCH'
  if grep -qE 'image: (pgvector|postgres)' docker-compose.yml; then
    echo '❌ docker-compose.yml enthält einen eigenen Postgres-Service – Abbruch.' >&2
    exit 1
  fi
  docker compose up -d --build
  docker ps --filter name=science-web --format '{{.Names}}\t{{.Status}}'
"

echo "✅ Deployt. Prüfen:"
echo "   curl -sI https://${APP_SLUG}.elmarhepp.de/ | head -1                  # 200"
echo "   curl -sI https://${APP_SLUG}.elmarhepp.de/apps/sonnensystem/ | head -1  # 200"
echo "   curl -sI https://${APP_SLUG}.elmarhepp.de/README.md | head -1         # 404"
