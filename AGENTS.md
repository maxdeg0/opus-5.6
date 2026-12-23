# AGENTS.md: instructions for coding agents in this repo

This is **opus-quant**, a free, runnable desk for turning **Claude Opus 5.6** into a 24/7 research-and-paper-trading team, made by **@MAXdeg0** (https://x.com/MAXdeg0). It follows Roan's article *How to Turn Claude Opus 5.6 Into a 24/7 Autonomous Trader*.

The desk rules are in [CLAUDE.md](CLAUDE.md). They apply to every agent, whatever tool you are.

## Non-negotiables

- **Paper / research only.** Never place real orders. No live exchange keys in this repo.
- **No forecasts.** Write rules; let code test them on raw price data.
- **Exam = data after 2026-11-01.** Test on it, never tune on it.
- **No peeking.** Signals use only data from before the bar they trade on; trades fill on the next bar.
- **Costs everywhere.** 0.1% per side (fees + spread + slippage).
- **Count every try.** Every idea and every change goes into `reports/trials.csv`, failures included.
- **Never edit `risk/`.** The human approves it once; deny rules lock it.
- **Never invent a number.** If it wasn't measured, write "not measured".

## Quick commands

```bash
./scripts/setup.sh                             # uv sync (from uv.lock) + demo data
uv run python data/make_demo_data.py           # synthetic hourly data with an exam split
uv run python scripts/fetch_data.py --symbol BTCUSDT --interval 1h   # real public klines (optional)
uv run python backtests/run.py data/demo_ETHUSDT_1h.csv 1 2026-11-01
uv run python scripts/weekly_review.py
uv run python live/run.py --once
uv run python -m unittest discover -s tests -v
```

Python runs through [uv](https://docs.astral.sh/uv/): dependencies are declared in `pyproject.toml` and pinned in `uv.lock`.
Use `uv run python ...` rather than a bare `python`, so every run uses the locked versions. Add a dependency with
`uv add <package>` (it updates both files) and mirror it in `requirements.txt` for pip users. Without uv,
`pip install -r requirements.txt` in a venv and drop the `uv run` prefix.
