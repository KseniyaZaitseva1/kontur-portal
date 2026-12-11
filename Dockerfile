FROM python:3.14-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PORTAL_HOST=0.0.0.0

COPY server.py ./
COPY web ./web

RUN mkdir -p /app/runtime

EXPOSE 8775

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD python -c "import os,sys,urllib.request; p=os.environ.get('PORTAL_PORT') or os.environ.get('PORT') or '8775'; sys.exit(0 if urllib.request.urlopen('http://127.0.0.1:%s/api/health' % p, timeout=3).status == 200 else 1)"

CMD ["python", "server.py"]
