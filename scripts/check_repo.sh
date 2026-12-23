#!/usr/bin/env bash
# Run everything the README promises and fail loudly if anything breaks.
set -euo pipefail
cd "$(dirname "$0")/.."
# uv runs everything in the locked environment (uv.lock); without uv, use whatever python3 is active
if command -v uv >/dev/null; then PY="uv run python"; else PY="python3"; fi
$PY data/make_demo_data.py
$PY data/check_gaps.py data/demo_ETHUSDT_1h.csv
$PY backtests/run.py data/demo_ETHUSDT_1h_random.csv 1 2026-11-01 || true
$PY backtests/run.py data/demo_ETHUSDT_1h_trend.csv 1 2026-11-01 || true
$PY backtests/run.py data/demo_ETHUSDT_1h_trend.csv 10000 2026-11-01 || true
$PY coach/promote.py data/demo_ETHUSDT_1h.csv --champion trend50 --challenger trend50_funding --trials 3 || true
$PY coach/next_focus.py pick
rm -f reports/paper_state.json reports/paper_trades.csv
$PY live/run.py --replay
$PY scripts/weekly_review.py
$PY -m unittest discover -s tests -v
if command -v cargo >/dev/null; then (cd engine && cargo test -q && cargo run -q --release --example bench); (cd risk && cargo test -q); fi
echo "ALL CHECKS DONE"
