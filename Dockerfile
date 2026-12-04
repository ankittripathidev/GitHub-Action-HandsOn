# ---- build stage ----
FROM python:3.14-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir pip==26.2.2 \
 && pip install --no-cache-dir --prefix=/install -r requirements.txt

# ---- final stage ----
FROM python:3.14-slim
WORKDIR /app

# hadolint ignore=DL3005
RUN apt-get update \
 && apt-get upgrade -y --no-install-recommends \
 && rm -rf /var/lib/apt/lists/*

COPY --from=builder /install /usr/local
COPY . .
RUN pip uninstall -y pip setuptools wheel || true
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]