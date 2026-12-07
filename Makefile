# AI Examples - Makefile
# Usage: make <target>

PROJECTS := $(patsubst %/pyproject.toml,%,$(wildcard projects/*/*/pyproject.toml))

.PHONY: help list sync-all lock-all lint clean

help:
	@echo "AI Examples - Commandes disponibles"
	@echo ""
	@echo "  make list      - Liste les projets"
	@echo "  make sync-all  - uv sync dans chaque projet (crée les .venv)"
	@echo "  make lock-all  - uv lock dans chaque projet"
	@echo "  make lint      - ruff check sur tout le dépôt (via uvx)"
	@echo "  make clean     - Supprime les .venv et __pycache__"

list:
	@for p in $(PROJECTS); do echo $$p; done

sync-all:
	@for p in $(PROJECTS); do echo "==> $$p"; (cd $$p && uv sync) || exit 1; done

lock-all:
	@for p in $(PROJECTS); do echo "==> $$p"; (cd $$p && uv lock) || exit 1; done

lint:
	uvx ruff check projects

clean:
	find projects -name .venv -type d -prune -exec rm -rf {} +
	find projects -name __pycache__ -type d -prune -exec rm -rf {} +
