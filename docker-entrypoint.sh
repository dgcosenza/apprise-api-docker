#!/usr/bin/env bash
set -euo pipefail
mkdir -p /tmp/apprise /config/store
exec /opt/apprise/webapp/supervisord-startup "$@"
