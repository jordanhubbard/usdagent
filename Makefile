VENV        := .venv
PYTHON      := $(VENV)/bin/python
PIP         := $(VENV)/bin/pip
PYTEST      := $(VENV)/bin/pytest
RUFF        := $(VENV)/bin/ruff
MYPY        := $(VENV)/bin/mypy
UVICORN     := $(VENV)/bin/uvicorn

.DEFAULT_GOAL := help

# ── venv & install ────────────────────────────────────────────────────────────

$(VENV)/bin/python:
	python3 -m venv $(VENV)
	$(PIP) install --quiet --upgrade pip

.venv/.installed: $(VENV)/bin/python pyproject.toml
	$(PIP) install -e .
	touch $@

.venv/.dev-installed: .venv/.installed
	$(PIP) install -e ".[dev]"
	touch $@

.PHONY: venv
venv: $(VENV)/bin/python  ## Create the virtual environment

.PHONY: install
install: .venv/.installed  ## Install runtime dependencies into venv

.PHONY: install-dev
install-dev: .venv/.dev-installed  ## Install runtime + dev dependencies into venv

# ── run ───────────────────────────────────────────────────────────────────────

.PHONY: run
run: .venv/.installed  ## Run the API server (production mode)
	PYTHONPATH=src $(UVICORN) usdagent.api:app --host 0.0.0.0 --port 8000

.PHONY: dev
dev: .venv/.installed  ## Run the API server with auto-reload
	PYTHONPATH=src $(UVICORN) usdagent.api:app --reload --host 0.0.0.0 --port 8000

# ── test & lint ───────────────────────────────────────────────────────────────

.PHONY: test
test: .venv/.dev-installed  ## Run the test suite
	PYTHONPATH=src $(PYTEST) tests/ -v

.PHONY: lint
lint: .venv/.dev-installed  ## Run ruff linter
	$(RUFF) check src/ tests/

.PHONY: format
format: .venv/.dev-installed  ## Auto-format with ruff
	$(RUFF) format src/ tests/

.PHONY: typecheck
typecheck: .venv/.dev-installed  ## Run mypy type checker
	$(MYPY) src/

# ── docker ────────────────────────────────────────────────────────────────────

.PHONY: docker-build
docker-build:  ## Build the Docker image
	docker build -t usdagent .

.PHONY: docker-up
docker-up:  ## Start services with docker-compose
	docker compose up --build

.PHONY: docker-down
docker-down:  ## Stop docker-compose services
	docker compose down

# ── clean ─────────────────────────────────────────────────────────────────────

.PHONY: clean
clean:  ## Remove venv and build artifacts
	rm -rf $(VENV) build dist src/*.egg-info src/usdagent.egg-info __pycache__ .pytest_cache .mypy_cache .ruff_cache
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete

# ── help ──────────────────────────────────────────────────────────────────────

.PHONY: help
help:  ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*##' $(MAKEFILE_LIST) | \
	  awk 'BEGIN {FS = ":.*##"}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'
