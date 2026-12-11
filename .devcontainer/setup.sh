#!/usr/bin/env bash
# Course Codespace setup: the Cline preset and, through it, the Google Cloud CLI (gcloud.sh). Python, Node,
# SQLite and git come with the universal image.
set -euo pipefail
bash "$(dirname "$0")/cline-defaults.sh" || echo "Cline preset failed; Cline will ask for the key and model" >&2
# The universal image ships an expired Yarn apt source that fails every apt-get update.
sudo rm -f /etc/apt/sources.list.d/yarn.list
echo "✓ Codespace ready: Cline on google/gemini-4-neon"
