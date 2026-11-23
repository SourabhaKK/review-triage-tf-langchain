.PHONY: check lint typecheck test

check: lint typecheck test

lint:
	ruff check .

typecheck:
	mypy

test:
	pytest
