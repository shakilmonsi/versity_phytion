FROM python:3.11-slim

# Install dependencies (libaio required by Oracle client)
RUN apt-get update && apt-get install -y libaio-dev wget unzip && rm -rf /var/lib/apt/lists/*

# Install python-oracledb (modern cx_Oracle replacement)
RUN pip install oracledb

# Copy app
WORKDIR /app
COPY app.py .

CMD ["python", "app.py"]
