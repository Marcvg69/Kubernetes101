#!/usr/bin/env bash
# Starts the FastAPI app locally using your current Python environment.
set -euo pipefail
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000