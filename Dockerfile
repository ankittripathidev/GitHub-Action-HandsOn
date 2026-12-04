# ---- build stage ----
FROM python:3.14-slim AS builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
 && pip install --no-cache-dir --prefix=/install -r requirements.txt

# ---- final stage ----
FROM python:3.14-slim
WORKDIR /app
COPY --from=builder /install /usr/local
COPY . .
# remove build tooling the app doesn't need at runtime
RUN pip uninstall -y pip setuptools wheel || true
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]