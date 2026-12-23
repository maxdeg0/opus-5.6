#!/usr/bin/env bash
# Set up the desk locally. Paper / research only.
# Uses uv (pyproject.toml + uv.lock) when it is installed, plain venv + pip otherwise.
set -euo pipefail
cd "$(dirname "$0")/.."
if command -v uv >/dev/null; then
  uv sync                                   # .venv with the exact versions pinned in uv.lock
  uv run python data/make_demo_data.py
  echo "Ready. Try: uv run python backtests/run.py data/demo_ETHUSDT_1h_random.csv 1 2026-11-01"
else
  echo "uv not found: falling back to venv + pip (see README for installing uv)"
  python3 -m venv .venv
  . .venv/bin/activate
  pip install -q -r requirements.txt
  python3 data/make_demo_data.py
  echo "Ready. Try: python3 backtests/run.py data/demo_ETHUSDT_1h_random.csv 1 2026-11-01"
fi
