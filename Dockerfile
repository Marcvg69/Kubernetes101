# Dockerfile for FastAPI app (multi-arch friendly)
# Notes for Apple Silicon (M1/M2):
# - When building locally, prefer: docker buildx build --platform=linux/arm64 ...
# - This image is slim and sets a non-root user for better security.

FROM python:3.11-slim

# Create non-root user
RUN useradd -m appuser

WORKDIR /app

# Speed up installs; do not write .pyc; keep stdout unbuffered
ENV PYTHONDONTWRITEBYTECODE=1     PYTHONUNBUFFERED=1

# System deps (curl used in health checks during CI sometimes)
RUN apt-get update && apt-get install -y --no-install-recommends     curl   && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip wheel &&     pip install --no-cache-dir -r requirements.txt

# Copy app
COPY app ./app

# Create a non-privileged port
EXPOSE 8000

# Switch to non-root
USER appuser

# Default command (uses Uvicorn ASGI server)
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]