# Use an official lightweight Python image
FROM python:3.11-slim

# Prevents Python from writing .pyc files and forces unbuffered stdout/stderr
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install system dependencies for mysqlclient and general tools
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    gcc \
    python3-dev \
    libmariadb-dev \
    pkg-config \
 && rm -rf /var/lib/apt/lists/*

# Set work directory
WORKDIR /app

# Copy your app files into the container
COPY . /app

# Install Python dependencies (Flask + MySQL client)
RUN pip install --no-cache-dir flask mysqlclient

# Expose port 5000 for Flask
EXPOSE 5000

# Default command to start the Flask app
CMD ["python", "app.py"]
