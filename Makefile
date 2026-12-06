help:
	@echo "Targets: hooks, lint"

hooks:
	pre-commit install

lint:
	pre-commit run --all-files

.PHONY: help hooks lint
