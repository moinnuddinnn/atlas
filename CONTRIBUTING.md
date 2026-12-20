# Workflow

Pick one issue and move it through Backlog, In progress, Review and Done. Branch from updated main using feat/atlas-1-gateway or fix/atlas-2-tracing. Use conventional commits, link the issue and include test evidence. Squash merge after CI passes.

After the first hosted run, configure a main ruleset requiring pull requests and both Python test checks. Disable force pushes and deletion. For solo work allow zero required approvals.

For each release update CHANGELOG.md, run make test and make demo, then annotate the semantic version tag on the merged commit. Publish release notes with limitations.

Report security issues privately to the maintainer. Exclude tokens, raw customer telemetry and private configuration from issues, logs and commits.

## Python quality checks

Install requirements-dev.txt in your virtual environment. Run make lint and make format-check for read-only checks. Use make format to rewrite formatting, review git diff and run make check before pushing. CI runs the same checks.
