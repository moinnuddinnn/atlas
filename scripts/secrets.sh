#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
scanner=.tools/gitleaks
[[ -x $scanner ]] || scanner=gitleaks
[[ $("$scanner" version) == 8.30.1 ]] || { echo 'Run make secrets-install or install Gitleaks 8.30.1 on PATH'; exit 2; }
exec "$scanner" git --redact=100 --no-banner "$@"
