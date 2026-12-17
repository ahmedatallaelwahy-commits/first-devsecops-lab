FROM python:3.11-slim

WORKDIR /app

RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN apt-get update && \
    apt-get purge -y python3-setuptools && \
    apt-get autoremove -y && \
    rm -rf /var/lib/apt/lists/* && \
    python3 -m pip install --no-cache-dir --break-system-packages --upgrade pip && \
    python3 -m pip uninstall -y setuptools || true && \
    python3 -m pip install --no-cache-dir --break-system-packages -r requirements.txt && \
    python3 -m pip install --no-cache-dir --break-system-packages "setuptools>=78.3.8"
COPY app.py .

RUN useradd -M -r -s /bin/false flaskuser && chown -R flaskuser:flaskuser /app
USER flaskuser

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]