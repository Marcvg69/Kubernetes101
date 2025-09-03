# Makefile with common developer tasks.
# Usage: run `make help` to see targets.

PYTHON ?= python3
PIP ?= pip
IMAGE ?= youruser/k8s101:dev
PLATFORM ?= linux/arm64

help: ## List commands
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?##' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

venv: ## Create a local virtual environment (.venv)
	$(PYTHON) -m venv .venv
	@echo "Run: source .venv/bin/activate"

install: ## Install Python dependencies into the active venv
	$(PIP) install -U pip wheel
	$(PIP) install -r requirements.txt

run: ## Run the FastAPI app locally
	uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

docker-build: ## Build Docker image (Apple Silicon: targets linux/arm64)
	docker buildx build --platform=$(PLATFORM) -t $(IMAGE) .

docker-run: ## Run Docker image locally
	docker run --rm -p 8000:8000 $(IMAGE)

k8s-apply: ## Apply all manifests to cluster
	kubectl apply -f k8s/

k8s-delete: ## Delete all manifests from cluster
	kubectl delete -f k8s/ || true