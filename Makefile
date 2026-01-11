APP_MODULE=local_devops_observability_lab.main:app

.PHONY: dev

dev:
	uv run uvicorn $(APP_MODULE) --reload --host 0.0.0.0 --port 8000

.PHONY: test

test:
	uv run pytest

.PHONY: lint

lint:
	uv run ruff check .
	uv run ruff format .
