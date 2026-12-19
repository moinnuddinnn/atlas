# ATLAS

Autonomous Telemetry, Learning and Adaptive Systems

ATLAS studies whether service dependencies help identify failures and guide recovery. The first release provides a local, read-only reliability baseline for later ML experiments.

## Run locally

Use Python 3.11+, Make and Git.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-dev.txt
make test
make demo
```

The demo compares the failed request fraction with the error allowance of a 99.9% success objective. A burn rate of 2 means errors are consuming the allowance twice as fast as planned. Zero traffic returns null. This single window is for measurement only.

## Publish from a fresh bundle clone

Authenticate with GitHub CLI using gh auth login, then run bash scripts/publish.sh. The script checks the account and creates a private repository. It stops if creation fails, including when the name already exists.

See [roadmap](docs/roadmap.md) and [contributing](CONTRIBUTING.md).
