# Contributing

Thanks for helping. Keep the desk honest:

1. Never add code that places real orders or reads secrets.
2. Any new rule or change must be logged in `reports/trials.csv` when tested.
3. Signals may only use data from before the bar they trade on. Add a test that proves it.
4. Do not loosen `risk/` defaults.
5. Run `./scripts/check_repo.sh` before opening a pull request (it uses `uv run` when uv is installed).
6. New Python dependencies: `uv add <package>` (updates `pyproject.toml` and `uv.lock`, commit both), and add the same line to `requirements.txt`.
