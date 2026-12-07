# NOBITA NB24 — free 24/7 deploy (Render / Oracle VPS / any Docker host)
FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    HOST=0.0.0.0

WORKDIR /app

# blackboxprotobuf is intentionally left out: the engine only uses it inside
# a try/except (optional protobuf dump in nb_reg.register_one), and it pins
# protobuf==3.x which conflicts with the *_pb2 modules (need protobuf>=5.27).
RUN pip install --no-cache-dir \
        "aiohttp>=3.9" "httpx>=0.25" "requests>=2.31" "pycryptodome>=3.20" \
        "protobuf>=5.27" "protobuf-decoder>=0.2" "colorama>=0.4.6" \
        "google-play-scraper>=1.2.4" "urllib3>=2.0"

COPY . .

EXPOSE 10000  # Render sets $PORT at runtime (webapp.py reads PORT env)
CMD ["python3", "webapp.py"]
