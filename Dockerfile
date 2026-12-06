ARG BUILD_FROM="ghcr.io/home-assistant/amd64-base:latest"
FROM ghcr.io/dwyschka/hsp-mqtt-bridge:main AS hsp

ARG BUILD_FROM
FROM $BUILD_FROM

COPY --from=hsp /bin/hsp-stove /bin/hsp-stove

COPY run.sh /
RUN chmod a+x /run.sh

CMD ["/run.sh"]
