# Standalone collector image: the collector uses only the Python standard library.
FROM python:3.12.16-alpine@sha256:3ed2b2d6f92e4b4fce1ae0ea0e6759f05799626387ec288962e947565ab7d3dc

WORKDIR /app
COPY src/collector/collector.py ./collector.py
COPY VERSION ./VERSION

ENV INFRADECK_STATE_DIR=/var/lib/infradeck-collector \
    HOST_PROC=/host/proc \
    HOST_ROOT=/hostfs \
    DOCKER_SOCKET_PATH=/var/run/docker.sock \
    PYTHONUNBUFFERED=1

VOLUME ["/var/lib/infradeck-collector"]

CMD ["python", "/app/collector.py"]
