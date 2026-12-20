FROM docker.io/library/alpine:latest@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

LABEL org.opencontainers.image.source=https://github.com/rjgraffham/tcp-udp-broadcast-relay
LABEL org.opencontainers.image.description="container for rebroadcasting inbound TCP4 traffic as UDP4 broadcast"
LABEL org.opencontainers.image.licenses=MIT

RUN apk update && apk add socat

COPY ./entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT /entrypoint.sh
