.PHONY: bootstrap install serve build clean lint check secrets-scan deploy-check help

PY ?= python3
VENV := .venv
BIN := $(VENV)/bin
PIP := $(BIN)/pip
MKDOCS := $(BIN)/mkdocs
PRECOMMIT := $(BIN)/pre-commit
DETECT_SECRETS := $(BIN)/detect-secrets

help:
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*?##/ {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

$(VENV)/.created:
	$(PY) -m venv $(VENV)
	$(PIP) install --upgrade pip
	@touch $@

bootstrap: $(VENV)/.created install ## Create venv, install pinned deps, install pre-commit hooks
	$(PRECOMMIT) install --install-hooks
	@echo ""
	@echo "Bootstrap complete. Next:"
	@echo "  make serve   # local site at http://127.0.0.1:8000"
	@echo "  make build   # produce ./site/"

install: $(VENV)/.created ## Install pinned dependencies into the venv
	$(PIP) install -r requirements.txt

serve: install ## Start MkDocs dev server with live reload
	$(MKDOCS) serve --dev-addr 127.0.0.1:8000

build: install ## Build the static site into ./site/
	$(MKDOCS) build --strict

clean: ## Remove build artifacts (keeps venv)
	rm -rf site .mkdocs_cache

lint: install ## Run pre-commit on all files
	$(PRECOMMIT) run --all-files

check: build lint secrets-scan ## Run all CI-equivalent checks locally

secrets-scan: install ## Scan tree for accidental secret commits
	$(DETECT_SECRETS) scan --baseline .secrets.baseline

deploy-check: ## Verify a build would succeed (mirror of CI)
	@$(MAKE) build
	@echo "Deploy-ready. CI will push ./site/ to gh-pages on merge to main."
