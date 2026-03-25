# environment/Dockerfile
FROM python:3.12-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY . .

# Create a non-privileged user for security
RUN useradd -m appuser
USER appuser

# Failure: Docker entrypoint calls start.sh but it is not executable by default in slim images 
# unless set in the Dockerfile or correctly given permissions.
# More importantly, if COPY . . happens, it might not preserve permissions if not handled.
ENTRYPOINT ["/bin/sh", "/app/start.sh"]
