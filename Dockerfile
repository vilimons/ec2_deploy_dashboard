FROM python:3.9-slim

RUN pip install --no-cache-dir streamlit pandas numpy pydeck

WORKDIR /app

COPY ./app.py /app/app.py

ENTRYPOINT ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]