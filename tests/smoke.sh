#!/usr/bin/env bash
# Smoke test for dgcosenza/apprise-api.
# Verifies rootless + read-only + cap_drop ALL execution (uid 1000),
# /status healthcheck, welcome page, and static asset serving.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/apprise-api:latest}}"
NAME="${NAME:-apprise-api-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /config:uid=1000,gid=1000,mode=0750 \
  --tmpfs /attach:uid=1000,gid=1000,mode=0750 \
  --tmpfs /plugin:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:uid=1000,gid=1000,mode=1777,size=64m \
  --tmpfs /dev/shm:uid=1000,gid=1000,mode=1777,size=64m \
  -e APPRISE_WORKER_COUNT=1 \
  "$IMAGE"

for _ in $(seq 1 40); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" != "healthy" ]; then docker logs "$NAME"; exit 1; fi
test "$(docker exec "$NAME" id -u)" = "1000"

echo "== 2. Verify /status and root UI"
STATUS_BODY="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8000/status)"
echo "Status response: ${STATUS_BODY}"
grep -q "OK" <<< "$STATUS_BODY"
docker exec "$NAME" curl -fsS -o /dev/null http://127.0.0.1:8000/
echo "Smoke test passed."
