# Docker Testing/Learning

## Following he below steps will billd a flask app connected to MYSQL database:
    1. Download a Docker.
    2. Run Docker ingin.
    3. Write our pyhton App in (app.py) file.
    4. Write our Docker file.
    5. Create our customer network
    6. Build MYSQL continer from the offical image and attach it to the network.
    7. Create our image for the Flask App from our docker file.
    8. Build our Flask App container.
    9. Run the Flask app and attach it to the same network.

## Issues and Solutions:

##### Issue: 
You will inconter and issue when building the App image due to MYSQLCline python library.

##### Solution:

 -You need to Prevents Python from writing .pyc files and forces unbuffered stdout/stderr when building the image by:

'''Bash
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
'''
 -You need to Install system dependencies for mysqlclient and generat tools by:
 
'''Bash
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    gcc \
    python3-dev \
    libmariadb-dev \
    pkg-config \
 && rm -rf /var/lib/apt/lists/*
'''
 -Then Install Python dependencies (Flask + MySQL client):

 '''Bash
 RUN pip install --no-cache-dir flask mysqlclient
 '''