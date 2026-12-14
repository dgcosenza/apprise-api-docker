# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:8aa5a7bf5a1955bddbe7d74fcdd0b91ab30e74362a8b73af672b0481b35b44a0
ARG APPRISE_API_VERSION=2.4.0

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/apprise-api-docker"

# ---- Stage 1: build Apprise API venv & translations on Debian 13 Python 3.13 ----
FROM ${DEBIAN_BASE} AS builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG APPRISE_API_VERSION
ARG DEBIAN_FRONTEND=noninteractive

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        git \
        libffi-dev \
        libssl-dev \
        pkg-config \
        python3 \
        python3-dev \
        python3-venv; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${APPRISE_API_VERSION}" https://github.com/caronc/apprise-api.git /src; \
    install -d /opt/apprise /opt/notices; \
    cp -a /src/apprise_api /opt/apprise/webapp; \
    cp -a /src/apprise_api/static /opt/apprise/static; \
    install -m 0644 /src/LICENSE /opt/notices/LICENSE; \
    python3 -m venv /opt/apprise/.venv; \
    /opt/apprise/.venv/bin/pip install --no-cache-dir --upgrade pip setuptools wheel; \
    /opt/apprise/.venv/bin/pip install --no-cache-dir \
        -r /src/requirements.txt \
        gunicorn \
        gevent \
        supervisor \
        polib \
        "urllib3>=2.8.0"; \
    /opt/apprise/.venv/bin/python /opt/apprise/webapp/apprise_translations.py; \
    /opt/apprise/.venv/bin/pip uninstall -y polib pip setuptools wheel || true; \
    rm -rf /opt/apprise/.venv/bin/pip* /opt/apprise/webapp/static; \
    chmod 0755 /opt/apprise/webapp/supervisord-startup /opt/apprise/webapp/etc/pruner-loop.sh

# ---- Stage 2: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libssl3t64 \
        nginx-light \
        python3 \
        sed \
        tini \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*; \
    groupadd --gid 1000 apprise; \
    useradd --uid 1000 --gid 1000 --home-dir /config --no-create-home --shell /usr/sbin/nologin apprise; \
    install -d -o apprise -g apprise -m 0750 /config /config/store /attach /plugin /tmp/apprise /var/log/nginx /var/lib/nginx; \
    install -d -m 0755 /usr/share/nginx/html/s; \
    touch /etc/nginx/server-override.conf /etc/nginx/location-override.conf

COPY --from=builder /opt/apprise/.venv/ /opt/apprise/.venv/
COPY --from=builder /opt/apprise/webapp/ /opt/apprise/webapp/
COPY --from=builder /opt/apprise/static/ /usr/share/nginx/html/s/
COPY --from=builder /opt/notices/ /usr/share/doc/apprise-api-notices/
COPY --chmod=0755 docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN set -eux; \
    ln -sf /opt/apprise/.venv/bin/supervisord /usr/local/bin/supervisord; \
    ln -sf /opt/apprise/.venv/bin/gunicorn /usr/local/bin/gunicorn; \
    ln -sfn /usr/lib/nginx/modules /opt/apprise/modules; \
    /opt/apprise/.venv/bin/python -c "import apprise, django; print('apprise', apprise.__version__, 'django', django.__version__)"

# ---- Stage 3: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG APPRISE_API_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/opt/apprise/.venv/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    TZ=Etc/UTC \
    APPRISE_CONFIG_DIR=/config \
    APPRISE_ATTACH_DIR=/attach \
    APPRISE_PLUGIN_PATHS=/plugin \
    APPRISE_WORKER_COUNT=2

WORKDIR /opt/apprise
VOLUME ["/config", "/attach", "/plugin"]
EXPOSE 8000/tcp

USER apprise

HEALTHCHECK --interval=30s --timeout=5s --start-period=25s --retries=3 \
    CMD ["curl", "-fsS", "-o", "/dev/null", "http://127.0.0.1:8000/status"]

ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/docker-entrypoint.sh"]

LABEL org.opencontainers.image.title="Apprise API (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch Apprise API notification gateway built from official source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/apprise-api" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${APPRISE_API_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.apprise_api.upstream_version="${APPRISE_API_VERSION}"
