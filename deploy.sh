#!/usr/bin/env bash
# LifeTV v14 — deploy the static landing page with Docker.
# Run from this folder (the one with index.html, Dockerfile and
# docker-compose.yml). One command does everything: build the image,
# replace the old container, start the new one, and check it answers.
#   ./deploy.sh            # serve on http://localhost:8080
#   PORT=9000 ./deploy.sh  # serve on http://localhost:9000
# Stop it later with:  docker compose down
set -euo pipefail

PORT="${PORT:-8080}"
export PORT
IMAGE="lifetv-v14:latest"
CONTAINER="lifetv-v14"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# 1. Files that must be here
for f in index.html Dockerfile docker-compose.yml nginx.conf; do
  if [ ! -f "$f" ]; then echo "Missing file: $f (run this script from the site folder)"; exit 1; fi
done
if [ ! -d assets ]; then echo "Missing folder: assets/ (run this script from the site folder)"; exit 1; fi

# 2. Docker must be installed and running
if ! command -v docker >/dev/null 2>&1; then
  echo "Docker is not installed. Install Docker first, then run ./deploy.sh again."
  exit 1
fi
if ! docker info >/dev/null 2>&1; then
  echo "Docker is installed but not running. Start Docker, then run ./deploy.sh again."
  exit 1
fi
if docker compose version >/dev/null 2>&1; then
  COMPOSE="docker compose"
elif command -v docker-compose >/dev/null 2>&1; then
  COMPOSE="docker-compose"
else
  echo "docker compose is not available. Update Docker to a version with compose, then try again."
  exit 1
fi

# 3. Build and (re)start — this replaces the old container if one exists
echo "Building $IMAGE ..."
$COMPOSE build
echo "Starting $CONTAINER on port $PORT ..."
$COMPOSE up -d --force-recreate

# 4. Wait until the site answers (up to ~30 seconds)
echo "Waiting for the site to answer ..."
ok=0
for i in $(seq 1 30); do
  if curl -fsS "http://localhost:$PORT/healthz" >/dev/null 2>&1; then ok=1; break; fi
  sleep 1
done
if [ "$ok" -ne 1 ]; then
  echo "The container started but the site did not answer on port $PORT."
  echo "Check the logs with: docker logs $CONTAINER"
  exit 1
fi

# 5. Confirm the real page loads (not just the health check)
if curl -fsS "http://localhost:$PORT/" | grep -q "Church, right on your TV"; then
  echo "Live: http://localhost:$PORT/  (LifeTV landing page is up)"
else
  echo "The site answers, but the headline was not found — check the files and run ./deploy.sh again."
  exit 1
fi
echo "Done. Stop it later with: docker compose down"
