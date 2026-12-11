#!/usr/bin/env bash
# Install the Google Cloud CLI (gcloud, bq, gsutil) in the home directory, once. Runs on create and on every
# start, so a Codespace made before this script existed gets it at its next start; when it is already there
# this does nothing. Sign in with the account your 2Hero team page shows:
#   gcloud auth login <you>@member.2hero.dev --no-launch-browser
#   gcloud config set project <your project>
set -euo pipefail
sdk="$HOME/google-cloud-sdk"
if [ ! -x "$sdk/bin/gcloud" ]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  curl -fsSL --retry 3 -o "$tmp/sdk.tar.gz" \
    https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-cli-linux-x86_64.tar.gz
  tar -xf "$tmp/sdk.tar.gz" -C "$tmp"
  rm -rf "$sdk"
  mv "$tmp/google-cloud-sdk" "$sdk"
  "$sdk/install.sh" --quiet --path-update false --command-completion false --usage-reporting false >/dev/null
fi
# On PATH for every shell and for Cline, whatever the shell's startup files say.
for tool in gcloud bq gsutil; do
  [ -L "/usr/local/bin/$tool" ] || sudo ln -sf "$sdk/bin/$tool" "/usr/local/bin/$tool"
done
echo "✓ Google Cloud CLI: $("$sdk/bin/gcloud" version 2>/dev/null | head -1)"
