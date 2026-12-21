# Read-only Docker API proxy: the only container that mounts the Docker socket.
# Standard library only. See src/collector/docker_proxy.py for exactly what it allows.
FROM python:3.12.16-alpine@sha256:3ed2b2d6f92e4b4fce1ae0ea0e6759f05799626387ec288962e947565ab7d3dc

WORKDIR /app
COPY src/collector/docker_proxy.py ./docker_proxy.py

ENV DOCKER_SOCKET_PATH=/var/run/docker.sock \
    INFRADECK_DOCKER_PROXY_SOCKET=/run/docker-proxy/docker.sock \
    PYTHONUNBUFFERED=1

USER 0:0
CMD ["python", "/app/docker_proxy.py"]
