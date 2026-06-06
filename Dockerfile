# Base image updated by Renovate, update versionCompatibility on Alpine base bump
FROM ghcr.io/ovyon/base:3.23-2026.05.0@sha256:3036cd72ba7755263cd103acc77cb0b438462720c2c8c23b7c2b52e52d7f4b50

SHELL ["/bin/ash", "-o", "pipefail", "-c"]

ARG MDNS_REPEATER_VERSION="1.2.0"

RUN \
    apk add --no-cache --virtual .build-deps \
        build-base \
        git \
    \
    && git clone -b ${MDNS_REPEATER_VERSION} --depth 1 \
        https://github.com/pvizeli/mdns-repeater /usr/src/mdns \
    && cd /usr/src/mdns \
    && gcc -O3 -o /usr/bin/mdns-repeater \
        mdns-repeater.c -DVERSION="\"${MDNS_REPEATER_VERSION}\"" \
    \
    && apk del .build-deps \
    && rm -rf \
        /usr/src/mdns

COPY rootfs /

LABEL \
    io.hass.type="multicast" \
    org.opencontainers.image.title="OVYON OS Multicast Plugin" \
    org.opencontainers.image.description="OVYON OS Supervisor plugin for Multicast" \
    org.opencontainers.image.authors="The OVYON OS Authors" \
    org.opencontainers.image.url="https://www.ovyon.io/" \
    org.opencontainers.image.documentation="https://www.ovyon.io/docs/" \
    org.opencontainers.image.licenses="Apache License 2.0"
