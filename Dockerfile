FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get upgrade -y && apt-get purge -y python3-setuptools || true && rm -rf /var/lib/apt/lists/*

FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get upgrade -y && apt-get purge -y python3-setuptools || true && rm -rf /var/lib/apt/lists/*

RUN python3 -m pip install --no-cache-dir --break-system-packages --upgrade pip "setuptools>=78.3.8" "wheel>=0.46.2" "jaraco.context>=6.1.0"

COPY requirements.txt .
RUN python3 -m pip install --no-cache-dir --break-system-packages -r requirements.txt && \
    python3 -m pip install --no-cache-dir --break-system-packages --force-reinstall --no-deps "setuptools>=78.1.1"

COPY app.py .

RUN id -u 1000 >/dev/null 2>&1 || useradd -m -u 1000 appuser && \
    (id -u appuser >/dev/null 2>&1 || useradd -m appuser) && \
    chown -R appuser:appuser /app
EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]

COPY requirements.txt .
RUN python3 -m pip install --no-cache-dir -r requirements.txt

COPY app.py .

RUN useradd -M -r -s /bin/false flaskuser && chown -R flaskuser:flaskuser /app
USER flaskuser
EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]