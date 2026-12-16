FROM python:3.11-slim

WORKDIR /app

# تحديث النظام وتنظيف الكاش
RUN apt-get update && apt-get upgrade -y && rm -rf /var/lib/apt/lists/*

# ترقية أدوات بايثون الأساسية وتنظيف أي بقايا قديمة
RUN python3 -m pip install --no-cache-dir --upgrade pip "setuptools>=78.1.1" "wheel>=0.46.2" "jaraco.context>=6.1.0"

COPY requirements.txt .
RUN python3 -m pip install --no-cache-dir -r requirements.txt

COPY app.py .

RUN useradd -m -u 1000 appuser && chown -R appuser:appuser /app
USER appuser

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]