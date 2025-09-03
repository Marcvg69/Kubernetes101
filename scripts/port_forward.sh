#!/usr/bin/env bash
# Port forward service to localhost:8000 for easy testing.
set -euo pipefail
kubectl -n k8s101 port-forward svc/k8s101-svc 8000:80