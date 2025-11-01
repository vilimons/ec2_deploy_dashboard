FROM python:3.9-slim

# Instala dependências
RUN pip install --no-cache-dir streamlit pandas numpy pydeck

# Define o diretório de trabalho
WORKDIR /app

# Copia o arquivo da aplicação
COPY ./app.py /app/app.py

# Expõe a porta que o Streamlit vai usar
EXPOSE 8501

# Comando para rodar a aplicação
ENTRYPOINT ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
