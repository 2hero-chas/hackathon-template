#!/usr/bin/env bash
# Preset Cline (extension 4.1.26) to OpenRouter with the course's default model (Gemini 4 Neon; the course key's guardrail also allows Gemini 4 Argon), skip its
# welcome screen, and fill in the team key from the OPENROUTER_API_KEY Codespaces secret when the repo has one.
# Runs on create and start. The extension reads ~/.cline/data/globalState.json (Plan/Act mode provider and model,
# welcomeViewCompleted) and secrets.json (openRouterApiKey); settings/providers.json is what its settings panel shows.
set -euo pipefail
python3 - <<'PY'
import json, os
data = os.path.expanduser("~/.cline/data")
model = "google/gemini-4-neon"
key = os.environ.get("OPENROUTER_API_KEY", "")

def load(path):
    try:
        with open(path) as f:
            return json.load(f)
    except (OSError, ValueError):
        return {}

def save(path, obj, mode=0o644):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    fd = os.open(path + ".tmp", os.O_WRONLY | os.O_CREAT | os.O_TRUNC, mode)
    with os.fdopen(fd, "w") as f:
        json.dump(obj, f)
    os.replace(path + ".tmp", path)

state_path = os.path.join(data, "globalState.json")
state = load(state_path)
# The course default is applied once per default: when it changes (or on first run) it replaces the model
# set before; after that the marker matches and a model you pick yourself in Cline is kept.
marker_path = os.path.join(data, ".2hero-default-model")
try:
    with open(marker_path) as f:
        applied = f.read().strip()
except OSError:
    applied = ""
switch = applied != model
for m in ("planMode", "actMode"):
    state.setdefault(m + "ApiProvider", "openrouter")
    if switch or not state.get(m + "OpenRouterModelId"):
        state[m + "OpenRouterModelId"] = model
if key:
    state["welcomeViewCompleted"] = True
save(state_path, state)

providers_path = os.path.join(data, "settings", "providers.json")
providers = load(providers_path) or {"version": 1, "modes": {}, "providers": {}}
providers["lastUsedProvider"] = "openrouter"
entry = providers.setdefault("providers", {}).setdefault("openrouter", {"tokenSource": "manual"})
settings = entry.setdefault("settings", {"provider": "openrouter"})
if switch or not settings.get("model"):
    settings["model"] = model
if key:
    settings["apiKey"] = key
save(providers_path, providers, 0o600)

if key:
    secrets_path = os.path.join(data, "secrets.json")
    secrets = load(secrets_path)
    secrets["openRouterApiKey"] = key
    save(secrets_path, secrets, 0o600)

with open(marker_path, "w") as f:
    f.write(model + "\n")

print("✓ Cline: OpenRouter", state["actModeOpenRouterModelId"], "key from secret" if key else "key not set: paste it from your 2Hero page")
PY

# The Google Cloud CLI, for the participant's own GCP project. Here too, because this script is what runs on
# every start: a Codespace made before gcloud.sh existed installs it at its next start.
bash "$(dirname "$0")/gcloud.sh" || echo "Google Cloud CLI install failed; run: bash .devcontainer/gcloud.sh" >&2
