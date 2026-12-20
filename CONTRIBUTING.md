# Workflow

Pick one issue and move it through Backlog, In progress, Review and Done. Branch from updated main using feat/atlas-1-gateway or fix/atlas-2-tracing. Use conventional commits, link the issue and include test evidence. Squash merge after CI passes.

After the first hosted run, configure a main ruleset requiring pull requests and both Python test checks. Disable force pushes and deletion. For solo work allow zero required approvals.

For each release update CHANGELOG.md, run make test and make demo, then annotate the semantic version tag on the merged commit. Publish release notes with limitations.

Follow the [security policy](SECURITY.md) for private reporting. Exclude tokens, raw customer telemetry and private configuration from issues, logs and commits.

## Python quality checks

Install requirements-dev.txt in your virtual environment. Run make lint and make format-check for read-only checks. Use make format to rewrite formatting, review git diff and run make check before pushing. CI runs the same checks.

## Coverage

Run make test for fast feedback. Run make coverage or make check before pushing.
The minimum is 90% combined statement and branch coverage of atlas, measured
separately on each CI Python version. Open htmlcov/index.html to inspect missed
paths. CI retains the HTML and coverage.xml reports for seven days, including
when the threshold fails. Add meaningful tests for missing paths before merging.

## Static typing

Run make typecheck after installing requirements-dev.txt. Strict mypy checks the
atlas package with the active Python interpreter. Annotate parameters and return
values, including -> None. Tests exercise invalid runtime inputs separately.
Both CI Python versions run this gate through make check.

## Commit hooks

Activate .venv and install requirements-dev.txt, then run make secrets-install and make hooks-install
once per clone. Keep the environment active when committing. Local hooks use
the pinned tools on PATH. Run make hooks to check all tracked files, as CI does.
Whitespace and final newline fixes modify files. Review git diff, stage the
intended corrections and retry. For formatting failures run make format first.
Run python -m pre_commit uninstall to remove the hook from this clone.

## Development dependency audit

Run make audit from an activated development environment with network access.
The scan resolves requirements-dev.txt and its dependencies for the current
Python version and checks known advisories. CI runs it after hooks on both
Python versions. Review requirement changes before resolving them locally.

For a finding, record the package, advisory and affected version. Identify
the direct dependency responsible, update its pin and rerun make audit and
make check. Document any remaining blocker in Jira. If resolution or advisory
lookup fails, check network access and retry. Never treat a failed lookup as
a clean result. The scan does not modify pins.

## Secret scanning

On Linux x86-64 run make secrets-install once per clone. This downloads
Gitleaks 8.30.1, verifies SHA-256 and installs under ignored .tools/.
On other systems put the same version on PATH. The commit hook scans staged
changes only, even under make hooks. Run make secrets for committed history
reachable from HEAD. CI fetches full history and runs both checks.

If blocked, remove the sensitive value, stage the correction and retry.
Rotate exposed credentials immediately and follow SECURITY.md. Never paste
secrets into issues or CI logs. Missing scanners fail the check.
