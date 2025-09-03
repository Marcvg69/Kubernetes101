
"""
Application settings module.

Reads environment variables provided by Kubernetes (ConfigMap/Secret) or local .env.
In a real app you might use python-dotenv, but we keep it stdlib-only for clarity.
"""
import os
from pydantic import BaseModel

class AppSettings(BaseModel):
    app_name: str = "k8s101"
    app_version: str = "0.1.0"
    message: str = os.getenv("APP_MESSAGE", "Hello from Kubernetes 101!")
    debug: bool = os.getenv("APP_DEBUG", "false").lower() == "true"
    # This is sensitive; we do NOT return it from public endpoints
    secret_token: str = os.getenv("APP_SECRET_TOKEN", "dev-token-not-for-prod")

def get_settings() -> AppSettings:
    # In larger apps: add caching; here we instantiate per call for simplicity
    return AppSettings()
