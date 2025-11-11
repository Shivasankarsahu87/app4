From python:3.11-slim

WORKDIR /app4

COPY . /app4

RUN pip install --no-cache-dir -r requirements.txt

#Enable pytest to find src
ENV PYTHONPATH=/app4/src

CMD ["pytest", "-v", "-s"]