FROM python:3.11-slim

# Evitamos archivos basura y aseguramos logs en tiempo real
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Directorio de trabajo
WORKDIR /app

# Instalamos dependencias de sistema (necesarias para Postgres en Python)
RUN apt-get update && apt-get install -y libpq-dev gcc && rm -rf /var/lib/apt/lists/*

# Instalamos las librerías
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos todo el código
COPY . .

# Comando de arranque (Asegúrate de que tu archivo se llame main.py)
CMD ["python", "src/main.py"]