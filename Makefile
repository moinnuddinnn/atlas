.PHONY: test demo
test:
	python -m pytest -q
demo:
	python -m atlas.slo

.PHONY: check
check: lint format-check coverage typecheck demo
	bash -n scripts/verify.sh
	python -m pip check

.PHONY: lint format-check format
lint:
	python -m ruff check .

format-check:
	python -m ruff format --check .

format:
	python -m ruff format .

.PHONY: coverage
coverage:
	python -m pytest -q --cov --cov-report=term-missing --cov-report=xml --cov-report=html

.PHONY: typecheck
typecheck:
	python -m mypy

.PHONY: hooks-install hooks
hooks-install:
	python -m pre_commit install

hooks:
	python -m pre_commit run --all-files

.PHONY: audit
audit:
	python -m pip_audit --strict -r requirements-dev.txt

.PHONY: secrets-install secrets
secrets-install:
	bash scripts/install-gitleaks.sh

secrets:
	bash scripts/secrets.sh --log-opts=HEAD

.PHONY: release-dry-run
release-dry-run: check hooks secrets audit
	bash scripts/release.sh
