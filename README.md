# Secure DevSecOps CI/CD Pipeline Lab 🛡️🚀



[![Security Scan](https://github.com/ahmedatallaelwahy-commits/first-devsecops-lab/actions/workflows/security-scan.yml/badge.svg)](https://github.com/ahmedatallaelwahy-commits/first-devsecops-lab/actions)

[![Docker Image Security](https://img.shields.io/badge/Trivy_Scan-Passed-success?style=flat&logo=aquasecurity)](https://github.com/aquasecurity/trivy)

[![Python SAST](https://img.shields.io/badge/Bandit_SAST-Passed-success?style=flat&logo=python)](https://github.com/PyCQA/bandit)



A fully automated, production-grade **DevSecOps CI/CD Pipeline** that enforces security scanning on code and container images before deployment. Built with Python (Flask), Docker, GitHub Actions, Bandit (SAST), and Trivy (Container Vulnerability Scanning).



---



## 🏗️ Architecture & Pipeline Flow



```text

[ Developer Push ] ──► [ GitHub Actions ]

                            │

                            ├──► [ Stage 1: Bandit SAST Scan ] (Python Code Security)

                            │

                            ├──► [ Stage 2: Docker Build ] (Non-root 'flaskuser', hardened image)

                            │

                            └──► [ Stage 3: Trivy Image Scan ] (Vulnerability & CVE check)

                                      │
                                      
                                      └───► [ Status: SUCCESS ✅ 
```
---

## 🌟 Key Features & Hardening Measures


### 1. Static Application Security Testing (SAST)

- Integrated **Bandit** in GitHub Actions to detect security flaws, hardcoded secrets, and common Python vulnerabilities before building the Docker image.


### 2. Docker Container Hardening

- **Non-Root Execution:** Configured dedicated `flaskuser` system user (`useradd -M -r -s /bin/false flaskuser`) ensuring zero root privileges inside the running container.

- **Minimal Attack Surface:** Built on top of `python:3.11-slim` with proper cleanup (`rm -rf /var/lib/apt/lists/*`).

- **Secure Base Configuration:** Proper ownership (`chown -R flaskuser:flaskuser /app`) and exposed port `5000` via Gunicorn.


### 3. Vulnerability Remediation (The Trivy Challenge)

- Successfully resolved critical image-level vulnerabilities, including **CVE-2025-47273** in legacy `setuptools` by implementing strict dependency patching and forcing `setuptools>=78.1.1` during build, ensuring a zero-vulnerability container scan.

---

## 🛠️ Technology Stack

- **Application:** Python 3.11, Flask, Gunicorn

- **Containerization:** Docker, Dockerfile (Hardened & Multi-stage approach)

- **CI/CD Orchestration:** GitHub Actions

- **Security Scanners:** Bandit (SAST), Trivy (Image & Vulnerability Scanner)

---

## 🚀 How to Run Locally

### Prerequisites

- Docker installed on your system.

### Build and Run

```bash

# Clone the repository

git clone https://github.com/ahmedatallaelwahy-commits/first-devsecops-lab.git

cd first-devsecops-lab

# Build the Docker image

docker build -t first-devsecops-lab:latest .

# Run the container

docker run -d -p 5000:5000 --name devsecops-app first-devsecops-lab:latest

```
Verify it's running:

```bash

curl http://localhost:5000

```

---

## 🛡️ CI/CD Pipeline Configuration

The GitHub Actions workflow (`.github/workflows/security-scan.yml`) runs on every push:

1. **Checkout & Environment Setup:** Prepares Python environment.

2. **Bandit SAST:** Runs `bandit -r . -f txt` to verify code security.

3. **Docker Build:** Builds the image with hardened user policies.

4. **Trivy Vulnerability Scan:** Runs Trivy container scanning with exit code enforcement on high/critical vulnerabilities.

---

## 📈 Results & Verification

- *Bandit SAST:* 0 vulnerabilities detected.

- **Trivy Container Scan:** Passed with 0 HIGH/CRITICAL vulnerabilities.

- **Pipeline Status:** 🟢 **SUCCESS (All checks passed in 1m 1s)


## Pipeline Execution Result

[![DevSecOps Security Pipeline Success](docs/Complete%20job%C2%B7%20pipeline-success.png)](docs/Complete%20job%C2%B7%20pipeline-success.png)
