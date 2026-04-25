# Imagen base ligera de Python
FROM python:3.11-slim
workdir /app
copy . .
# Copiar dependencias primero (para aprovechar cache de Docker)
COPY requirements.txt .

# Instalar dependencias
RUN pip install --no-cache-dir -r requirements.txt

# Comando para ejecutar la app
CMD ["python", "app.py"]