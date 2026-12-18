
FROM python:3.13-slim

WORKDIR /app

# Update Debian operating system packages
RUN apt-get update && \
    apt-get upgrade -y && \
    rm -rf /var/lib/apt/lists/*

# Upgrade pip and its bundled dependencies
RUN python -m pip install --no-cache-dir --upgrade pip==26.3.1

# Copy dependency file
COPY requirements.txt .

# Install application dependencies
RUN python -m pip install --no-cache-dir -r requirements.txt

# Upgrade vulnerable Python packages
RUN python -m pip install --no-cache-dir --upgrade \
    "setuptools>=78.1.1" \
    "urllib3>=2.8.0" \
    "msgpack>=1.2.3"

# Copy application and tests
COPY app/ ./app/
COPY tests/ ./tests/

EXPOSE 5000

CMD ["python", "app/app.py"]
