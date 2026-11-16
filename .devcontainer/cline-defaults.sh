#!/usr/bin/env bash
# Preset Cline (extension 4.1.26) to OpenRouter with the one model the course key's guardrail allows (Gemini 4 Argon), skip its
# welcome screen, and fill in the team key from the OPENROUTER_API_KEY Codespaces secret when the repo has one.
# Runs on create and start. The extension reads ~/.cline/data/globalState.json (Plan/Act mode provider and model,
# welcomeViewCompleted) and secrets.json (openRouterApiKey); settings/providers.json is what its settings panel shows.
set -euo pipefail
python3 - <<'PY'
import json, os
data = os.path.expanduser("~/.cline/data")
model = "google/gemini-4-argon"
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
for m in ("planMode", "actMode"):
    state.setdefault(m + "ApiProvider", "openrouter")
    state.setdefault(m + "OpenRouterModelId", model)
if key:
    state["welcomeViewCompleted"] = True
save(state_path, state)

providers_path = os.path.join(data, "settings", "providers.json")
providers = load(providers_path) or {"version": 1, "modes": {}, "providers": {}}
providers["lastUsedProvider"] = "openrouter"
entry = providers.setdefault("providers", {}).setdefault("openrouter", {"tokenSource": "manual"})
settings = entry.setdefault("settings", {"provider": "openrouter"})
settings.setdefault("model", model)
if key:
    settings["apiKey"] = key
save(providers_path, providers, 0o600)

if key:
    secrets_path = os.path.join(data, "secrets.json")
    secrets = load(secrets_path)
    secrets["openRouterApiKey"] = key
    save(secrets_path, secrets, 0o600)

print("✓ Cline: OpenRouter", model, "key from secret" if key else "key not set: paste it from your 2Hero page")
PY
