.PHONY: test demo
test:
	python -m pytest -q
demo:
	python -m atlas.slo
