FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN useradd --create-home --uid 1001 appuser

COPY --chown=appuser:appuser app/app.py ./app.py

USER appuser
EXPOSE 8000


HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
 CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/health', timeout=2)"]

CMD ["python", "app.py"]
