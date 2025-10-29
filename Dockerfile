FROM python:3.7


RUN apt-get update && apt-get install -y \
    python3-dev \
    build-essential


WORKDIR /app


ADD . /app

RUN pip install --upgrade pip
RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 5000


CMD ["python", "app.py"]