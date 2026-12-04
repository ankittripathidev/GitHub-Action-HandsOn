FROM python:3.14-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Remove stale third-party SBOM
RUN rm -f /usr/local/lib/python3.14/site-packages/pip/_vendor/bom.cdx.json

COPY . .

EXPOSE 80

CMD ["gunicorn", "--bind", "0.0.0.0:80", "app:app"]