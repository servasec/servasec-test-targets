# Vulnerable Docker image for container scanner testing (grype, trivy, snyk)
# Uses intentionally old versions with known CVEs
FROM python:3.9-slim-bullseye

# Vulnerable system packages — no version pins,
# bullseye repos already ship old versions with known CVEs.
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    libssl1.1 \
    libcurl4 \
    && rm -rf /var/lib/apt/lists/*

# Vulnerable Python packages
RUN pip install --no-cache-dir \
    flask==2.2.5 \
    requests==2.28.0 \
    django==3.2.0 \
    cryptography==38.0.0 \
    pillow==9.3.0

WORKDIR /app
COPY app.py .

CMD ["python", "app.py"]
