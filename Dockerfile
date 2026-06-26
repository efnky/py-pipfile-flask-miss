FROM python:3.12-slim AS builder
WORKDIR /app
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
RUN pip install --no-cache-dir pipenv
COPY Pipfile Pipfile.lock* ./
RUN pipenv requirements > requirements.txt && \
    pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1
ENV PATH="/opt/venv/bin:$PATH"
ENV PORT=8000
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY app.py ./
EXPOSE 8000
USER 1001
CMD ["gunicorn", "app:app", "--bind", "0.0.0.0:8000"]