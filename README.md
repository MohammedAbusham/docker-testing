# Docker Flask + MySQL Setup (Learning Project)

This project demonstrates how to **build and run a Flask application connected to a MySQL database** using Docker.  
It’s intended as a learning resource for understanding containerized development workflows.

---

## 🚀 Steps to Build and Run

Follow the steps below to build and run your Flask + MySQL setup:

1. **Install Docker**  
   Download and install [Docker Desktop](https://www.docker.com/products/docker-desktop/).

2. **Start the Docker Engine**  
   Ensure the Docker daemon is running before proceeding.

3. **Create Your Flask Application**  
   Write your Python application in a file named `app.py`.

4. **Create a Dockerfile**  
   Define your Flask app’s Docker image using a Dockerfile (see example below).

5. **Create a Custom Docker Network**  
   ```bash
   docker network create flask-mysql-net
   ```

6. **Run a MySQL Container**  
   Build a MySQL container from the official image and attach it to the network:
   ```bash
   docker run -d --name mysql_db --network flask-mysql-net      -e MYSQL_ROOT_PASSWORD=pass      -e MYSQL_DATABASE=testdb      mysql:8
   ```

7. **Build the Flask App Image**  
   ```bash
   docker build -t flask-mysql-app .
   ```

8. **Run the Flask Container**  
   ```bash
   docker run -d --name flask_app --network flask-mysql-net -p 5000:5000 flask-mysql-app
   ```

9. **Access the Flask Application**  
   Visit [http://localhost:5000](http://localhost:5000) in your browser.

---

## ⚙️ Common Issue and Solution

### 🧩 Issue  
You might encounter a build error related to the **`mysqlclient`** Python library when building the Flask image.

### ✅ Solution  

To fix this, make the following additions to your **Dockerfile**:

#### 1. Prevent Python from writing `.pyc` files and enable unbuffered output
```dockerfile
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
```

#### 2. Install required system dependencies
```dockerfile
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    gcc \
    python3-dev \
    libmariadb-dev \
    pkg-config \
 && rm -rf /var/lib/apt/lists/*
```

#### 3. Install Python dependencies
```dockerfile
RUN pip install --no-cache-dir flask mysqlclient
```

---

## 🧠 Summary

| Step | Description |
|------|--------------|
| 1 | Install and start Docker |
| 2 | Create Flask app (`app.py`) |
| 3 | Write Dockerfile |
| 4 | Create Docker network |
| 5 | Run MySQL container |
| 6 | Build and run Flask container |
| 7 | Access app via `http://localhost:5000` |

---

### 🧩 Notes
- Use Docker networks to allow containers (Flask and MySQL) to communicate securely.
- The MySQL container must be running **before** you start the Flask container.
- You can customize environment variables for MySQL (e.g., username, password, database name).
