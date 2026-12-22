# Contributing to ATLAS

## Set up a clean checkout

Use Git, Bash, Make and Python 3.11 or 3.12 with venv to match CI.
The Linux x86-64 installer also needs curl, tar and coreutils. On other
platforms install Gitleaks 8.30.1 on PATH and skip make secrets-install.

```bash
git clone https://github.com/moinnuddinnn/atlas.git
cd atlas
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements-dev.txt
make secrets-install
make hooks-install
make check
make hooks
make secrets
make audit
```

In an existing checkout, activate .venv each session. Refresh dependencies
when the requirements change. Install hooks once per clone.

## Take one ticket from Jira to review

1. Read the acceptance criteria, agree on the smallest verifiable change
   and move the ticket to In Progress. External contributors can reference
   a GitHub issue if Jira is unavailable.
2. Start with a clean working tree. Use type/ATLAS-number-short-description
   for the branch. Substitute your own ticket in the example below.

```bash
git switch main
git pull --ff-only origin main
git switch -c docs/ATLAS-22-standards
```

3. Add tests for changed behavior, including a failure case. For docs,
   reproduce instructions in a fresh clone. For ML work, record the data
   version, split, seed, baseline and evaluation metric.
4. Stage only intended files. Review git diff --cached and run git diff
   --cached --check. Use a conventional commit type such as feat, fix,
   docs, test, ci or refactor. Keep the Jira key in the squash title.

```bash
git add CONTRIBUTING.md .github/pull_request_template.md
git diff --cached --check
git commit -m "docs: document engineering workflow (ATLAS-22)"
make check && make hooks && make secrets && make audit
git push -u origin HEAD
```

5. Open a PR against main with the ticket link, evidence and rollback steps.
   For a fork, push to your fork and select the upstream main branch as base.
   Follow the [security policy](SECURITY.md) for sensitive reports.

## Definition of Done

- Acceptance criteria are demonstrated with sanitized evidence in the PR.
- Both CI Python jobs pass on the reviewed revision. Review comments are resolved.
- Update affected docs and record user-visible changes in CHANGELOG.md.
- Squash merge, verify the result on main and link the merged PR in Jira
  before marking the ticket Done. Track deferred work separately.

For a release, run the full checks on the merged commit, annotate the
semantic version tag and publish release notes with known limitations.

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

## Code ownership

[CODEOWNERS](.github/CODEOWNERS) routes review to @moinnuddinnn across
the repository. Keep the default first. The last matching rule wins.
When delegating, list all intended owners together on the matching line
and verify their write access. Keep mandatory owner approval disabled
while there is only one maintainer. Existing CI checks still apply.

For a proposed change, use GitHub CLI on the pushed branch and check
that the errors array is empty before merging:

```bash
gh api --method GET repos/moinnuddinnn/atlas/codeowners/errors -f ref="$(git branch --show-current)" --jq '.errors'
```
