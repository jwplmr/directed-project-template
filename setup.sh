#!/usr/bin/env bash
set -euo pipefail

GITHUB_APP_URL="https://github.com/apps/directed-ai/installations/new"
SLACK_APP_URL="https://slack.com/oauth/v2/authorize?client_id=8387597429251.11556676164530&scope=app_mentions:read,assistant:write,channels:history,channels:read,chat:write,groups:history,groups:read,im:history,im:read,im:write,mpim:history,mpim:read,users:read,users:read.email&user_scope=chat:write"
INTEGRATIONS_URL="https://hub.directed.ai/sessions/integrations"

cd "$(dirname "$0")"

echo ""
echo "=== Directed Project Setup ==="
echo ""

# 1. Check Node.js 22.18+
echo "[1/4] Checking Node.js..."
if ! command -v node >/dev/null 2>&1; then
  echo ""
  echo "Node.js 22.18 or later is required, but Node.js is not installed."
  echo "Install it from https://nodejs.org (choose LTS / 22+) or run: brew install node@22"
  echo "Then open a new terminal and run ./setup.sh again."
  exit 1
fi

NODE_VERSION="$(node -p 'process.versions.node')"
if ! node -e 'const [maj, min] = process.versions.node.split(".").map(Number); process.exit(maj > 22 || (maj === 22 && min >= 18) ? 0 : 1);'; then
  echo ""
  echo "Found Node.js v${NODE_VERSION}, but Directed requires Node.js 22.18 or later."
  echo "Update Node.js from https://nodejs.org (or: brew install node@22), then run ./setup.sh again."
  exit 1
fi
echo "OK (Node.js v${NODE_VERSION})"

# 2. Install Directed CLI if missing
echo ""
echo "[2/4] Checking Directed CLI..."
if command -v directed >/dev/null 2>&1; then
  echo "OK (already installed: $(command -v directed))"
else
  echo "Installing Directed CLI..."
  curl -fsSL https://hub.directed.ai/cli/install.sh | bash
  if ! command -v directed >/dev/null 2>&1; then
    echo ""
    echo "Directed was installed, but 'directed' is not on your PATH yet."
    echo "Open a new terminal window and run ./setup.sh again."
    exit 1
  fi
fi

# 3. Sign in and link GitHub / Slack
echo ""
echo "[3/4] Signing in to Directed..."
echo "A browser window will open. Sign in, then link GitHub and Slack if prompted."
directed login

# 4. Turn on sync for this folder
echo ""
echo "[4/4] Enabling Directed sync for this folder..."
directed sync on

# Verify GitHub App & team connection
echo ""
echo "Checking repository connection..."
if TEAM_JSON="$(directed team --refresh 2>&1)"; then
  echo "Connected! Team for this project:"
  echo "$TEAM_JSON"
  echo ""
  echo "You're all set. Open Claude Code (claude), Codex (codex), or Antigravity (agy) in this folder to start."
else
  echo ""
  echo "Almost done! Directed couldn't read this repository's team yet:"
  echo "  $TEAM_JSON"
  echo ""
  echo "Check these three things:"
  echo "  1. Link your GitHub account in Directed: ${INTEGRATIONS_URL}"
  echo "  2. Repo owner: install the Directed GitHub App on this repo: ${GITHUB_APP_URL}"
  echo "  3. Install the Shannon Slack app in your Slack workspace: ${SLACK_APP_URL}"
  echo ""
  echo "Once those are done, run: directed team --refresh"
fi
