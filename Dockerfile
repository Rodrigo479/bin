# Pull base image
FROM python:3.11-slim-bullseye
# Set environment variables
ENV PIP_DISABLE_PIP_VERSION_CHECK 1
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
# Set work directory
WORKDIR /code
# Install dependencies
COPY ./requirements.txt .
RUN pip install -r requirements.txt 
# Copy project
COPY . .

#Si aparece el error No module named 'cgi', utilizar python 3.11
#Si el error continúa después de cambiar a 3.11, ejecutar:
#docker compose down --volumes --remove-orphans
#docker compose build --no-cache
#docker compose up
