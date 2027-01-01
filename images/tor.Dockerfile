# Tor from Debian's package, pinned: a new Debian release of it fails the build,
# which is the signal to bump the version here and the image tag in compose.yaml.
FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
RUN apt-get update && apt-get install -y --no-install-recommends tor=0.4.9.15-0+deb13u1 \
    && rm -rf /var/lib/apt/lists/* \
    && usermod -u 1001 debian-tor && groupmod -g 1001 debian-tor \
    && install -d -o 1001 -g 1001 -m 700 /var/lib/tor
COPY tor-start /usr/local/bin/tor-start
USER 1001:1001
ENTRYPOINT ["tor-start"]
