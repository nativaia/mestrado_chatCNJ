# Dockerfile
FROM python:3.11-slim

WORKDIR /code

# Copia apenas o requirements primeiro para aproveitar o cache do Docker
COPY ./requirements.txt /code/requirements.txt

# Instala dependências
RUN pip install --no-cache-dir --upgrade -r /code/requirements.txt

# Copia o restante do código
COPY . /code/

# Expõe a porta correta para esta aplicação
EXPOSE 8001

# Comando padrão (pode ser sobrescrito pelo docker-compose)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8001"]