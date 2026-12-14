FROM python:3.12

WORKDIR /build
COPY src/ src/
RUN python -m zipapp src -o app.pyz

FROM python:3.12-slim

WORKDIR /app
COPY --from=0 /build/app.pyz .

RUN useradd app
USER app

ENV PYTHONUNBUFFERED=1
EXPOSE 8080

HEALTHCHECK CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://localhost:8080/health')"]

ENTRYPOINT ["python", "app.pyz"]