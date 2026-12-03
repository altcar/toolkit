#!/usr/bin/env bash
set -euo pipefail

ROOT="$(realpath "$(dirname "$0")/..")"
cd "$ROOT"

# Generate toolkit config if missing
if [ ! -f config/overleaf.rc ]; then
  bin/init
fi

# Bind publicly inside the Codespace so the forwarded port works
sed -i 's/^OVERLEAF_LISTEN_IP=.*/OVERLEAF_LISTEN_IP=0.0.0.0/' config/overleaf.rc
sed -i 's/^OVERLEAF_PORT=.*/OVERLEAF_PORT=8080/' config/overleaf.rc
sed -i 's/^SIBLING_CONTAINERS_ENABLED=.*/SIBLING_CONTAINERS_ENABLED=false/' config/overleaf.rc

# Use the image built by altcar/overleaf CI
if grep -q '^OVERLEAF_IMAGE_NAME=' config/overleaf.rc; then
  sed -i 's|^OVERLEAF_IMAGE_NAME=.*|OVERLEAF_IMAGE_NAME=ghcr.io/altcar/overleaf|' config/overleaf.rc
else
  echo 'OVERLEAF_IMAGE_NAME=ghcr.io/altcar/overleaf' >> config/overleaf.rc
fi
echo 'main' > config/version

echo "Overleaf toolkit configured. Starting containers..."
bin/up -d
