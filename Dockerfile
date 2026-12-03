FROM python:3.12.14-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir --upgrade pip
RUN pip install --no-cache-dir -r /app/requirements.txt

# A6-128: Diretório de cache do modelo de embeddings (carregado sob demanda quando RAG_ENABLED=true)
ENV RAG_PASTA_MODELO=/opt/modelos
RUN mkdir -p /opt/modelos && chmod -R 777 /opt/modelos

COPY . /app

RUN useradd --system --no-create-home appuser && chown -R appuser:appuser /app
USER appuser

EXPOSE 8000

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]