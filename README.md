# Kubernetes 101 – Starter Project

This repository is a minimal, well-documented example to complete a Kubernetes 101 challenge end to end on macOS (Apple Silicon / M1) using VS Code. It includes:

- A tiny **FastAPI** web service with health and config endpoints
- A Dockerfile (multi-arch friendly) and Makefile helpers
- Kubernetes manifests: **Namespace, ConfigMap, Secret, Deployment, Service, Ingress**
- Developer UX niceties for macOS + VS Code

> **Repo name note**: you mentioned `Kuberenetes101` (typo). In this scaffold we use `Kubernetes101`. You can rename the folder when pushing to GitHub if you want to keep the original name.

---

## ✨ Features

- **/           ** → Hello + app metadata
- **/healthz    ** → Liveness check (200 OK)
- **/env        ** → Shows config sourced from ConfigMap/Secret (safe subset)
- **Graceful** startup/shutdown logs
- **Probes** configured in Deployment

---

## 🧱 Project structure

```
Kubernetes101/
├─ app/
│  ├─ main.py
│  ├─ __init__.py
│  └─ settings.py
├─ k8s/
│  ├─ 00-namespace.yaml
│  ├─ 10-configmap.yaml
│  ├─ 11-secret.yaml
│  ├─ 20-deployment.yaml
│  ├─ 30-service.yaml
│  └─ 40-ingress.yaml
├─ scripts/
│  ├─ dev_start.sh
│  └─ port_forward.sh
├─ .vscode/
│  ├─ settings.json
│  └─ extensions.json
├─ .gitignore
├─ requirements.txt
├─ Dockerfile
├─ Makefile
└─ README.md
```

---

## 🔧 Prerequisites

- Python 3.11+ (works on macOS arm64)
- Docker Desktop (enable Kubernetes if you like, or use minikube/kind)
- `kubectl` installed and configured
- Optional: `minikube` or `kind` for local clusters
- VS Code with Python extension

---

## 🚀 Quick start (local dev)

```bash
# 1) Create & activate a virtual env (macOS / zsh)
python3 -m venv .venv
source .venv/bin/activate

# 2) Install deps
pip install -U pip wheel
pip install -r requirements.txt

# 3) Run the app
make run      # or: uvicorn app.main:app --reload --host 0.0.0.0 --port 8000

# 4) Hit it!
curl http://127.0.0.1:8000/
curl http://127.0.0.1:8000/healthz
curl http://127.0.0.1:8000/env
```

---

## 🧰 Docker (Apple Silicon friendly)

```bash
# Build (multi-arch ready via buildx; platform flag helpful on M1)
docker buildx build --platform=linux/arm64 -t youruser/k8s101:dev .

# Run locally
docker run --rm -p 8000:8000 youruser/k8s101:dev
```

---

## ☸️ Kubernetes

Update the image name in `k8s/20-deployment.yaml` (search for `youruser/k8s101:dev`) or use `make k8s-apply` after setting `IMAGE` env.

```bash
# If using minikube, ensure ingress addon (for NGINX) if you want Ingress:
minikube addons enable ingress

# Apply all manifests
kubectl apply -f k8s/

# Check
kubectl get pods -n k8s101
kubectl get svc -n k8s101

# Optional: Port forward to test without Ingress
./scripts/port_forward.sh
# Visit http://127.0.0.1:8000
```

**Namespace:** `k8s101` (see `k8s/00-namespace.yaml`).

---

## 🧪 Probes, config and secrets

- **Liveness/Readiness** probes hit `/healthz`.
- **ConfigMap** sets `APP_MESSAGE` and `APP_DEBUG`.
- **Secret** sets `APP_SECRET_TOKEN` (base64 data stored via `stringData`).
- App reads env via `settings.py` and only exposes **safe** fields on `/env`.

---

## 🧭 Makefile targets

```bash
make help             # List commands
make venv             # Create virtual env
make install          # Install requirements
make run              # Start locally (uvicorn)
make docker-build     # Build Docker image
make docker-run       # Run Docker image
make k8s-apply        # kubectl apply -f k8s
make k8s-delete       # kubectl delete -f k8s
```

---

## 📝 VS Code tips

- The workspace points to `.venv` automatically.
- Recommended extensions are listed in `.vscode/extensions.json`.

---

## 📦 Publishing

1. Create a GitHub repo (`Kuberenetes101` if you want to preserve the original name).
2. Push this scaffold:
   ```bash
   git init
   git remote add origin <YOUR-REPO-URL>
   git add .
   git commit -m "Kubernetes 101 scaffold"
   git branch -M main
   git push -u origin main
   ```

3. Optionally set up GitHub Actions later for CI.

Happy shipping! 🚢