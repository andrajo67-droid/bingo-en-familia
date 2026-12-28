# Bingo en familia: servidor con WebSockets para hosting (Render, Hugging Face Spaces...).
FROM python:3.12-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .
# Hugging Face Spaces usa el puerto 7860; Render inyecta PORT.
ENV PORT=7860
EXPOSE 7860
CMD ["python", "app.py"]
