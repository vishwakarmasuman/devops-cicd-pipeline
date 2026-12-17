
# Use an official Python image
FROM python:3.13-slim

# Set the working directory
WORKDIR /app

# Copy dependency file
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application and tests
COPY app/ ./app/
COPY tests/ ./tests/

# Expose Flask port
EXPOSE 5000

# Start Flask application
CMD ["python", "app/app.py"]
