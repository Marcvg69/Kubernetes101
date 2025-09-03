
"""
FastAPI demo app for Kubernetes 101 challenge.

Endpoints:
- GET /         : Returns hello message and app metadata.
- GET /healthz  : Simple health endpoint for liveness/readiness probes.
- GET /env      : Shows SAFE configuration values (excludes secrets).

The app is deliberately small and heavily commented to help learning.
"""
from fastapi import FastAPI
from fastapi.responses import JSONResponse
from .settings import get_settings

app = FastAPI(title="Kubernetes 101 Demo", version="0.1.0")

@app.get("/", tags=["root"])
def root():
    """
    Root endpoint returning a friendly message and app metadata.
    This demonstrates how environment variables shape the response.
    """
    s = get_settings()
    payload = {
        "message": s.message,
        "app": s.app_name,
        "version": s.app_version,
        "debug": s.debug,
    }
    return JSONResponse(payload)

@app.get("/healthz", tags=["health"])
def healthz():
    """
    Health endpoint used by Kubernetes liveness/readiness probes.
    Returning 200 OK signals the container is healthy and ready.
    """
    return JSONResponse({"status": "ok"})

@app.get("/env", tags=["config"])
def env():
    """
    Returns a SAFE subset of the environment/configuration.
    Note: We intentionally DO NOT include `secret_token` here.
    """
    s = get_settings()
    return JSONResponse({
        "app": s.app_name,
        "version": s.app_version,
        "message": s.message,
        "debug": s.debug,
    })
