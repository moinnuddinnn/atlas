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

## Verify an existing GitHub checkout

Run make check locally. Then run bash scripts/verify.sh with GitHub CLI authenticated to check main, the original tag and hosted CI. The initial publication script was retired after bootstrap.

See [roadmap](docs/roadmap.md) and [contributing](CONTRIBUTING.md).
