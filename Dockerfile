# (Aula #04) FROM - Define a imagem base. Usaremos uma imagem oficial do Python.
FROM python:3.9-slim

# Define variáveis de ambiente para o Python não gerar arquivos .pyc e não usar buffer
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Define o diretório de trabalho dentro do container
WORKDIR /app

# Copia o arquivo de dependências para dentro do container
COPY requirements.txt .

# (Aula #04) RUN - Executa o comando para instalar as dependências
RUN pip install -r requirements.txt

# Copia o código da sua aplicação (a pasta 'app') para dentro do container
COPY ./app .

# (Aula #04) VOLUME - Define o volume para os arquivos de upload.
# Embora o volume em si seja criado no docker-compose, aqui indicamos
# que este diretório é destinado a ter um volume montado.
VOLUME /app/media_files

# Expõe a porta 8000, que é a porta que o Gunicorn vai usar
EXPOSE 8000

# Comando para iniciar a aplicação com Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "galeria.wsgi:application"]