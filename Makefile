.PHONY: test demo
test:
	python -m pytest -q
demo:
	python -m atlas.slo

.PHONY: check
check: test demo
	bash -n scripts/verify.sh
	python -m pip check
