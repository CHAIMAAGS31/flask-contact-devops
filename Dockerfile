FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /data
RUN cp /app/contacts.csv /data/contacts.csv

ENV CSV_FILE=/data/contacts.csv

EXPOSE 5000

CMD ["python", "app.py"]