#!/usr/bin/env bash
set -euo pipefail

export KIRO_CREDS_FILE="${KIRO_CREDS_FILE:-$HOME/.aws/sso/cache/kiro-auth-token.json}"
export PROXY_API_KEY="${PROXY_API_KEY:?set PROXY_API_KEY first}"

source .venv/bin/activate
python main.py --host 127.0.0.1 --port 8000
