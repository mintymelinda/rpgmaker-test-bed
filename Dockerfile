FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    DISPLAY=:0 \
    WINEARCH=win32 \
    WINEPREFIX=/config/wineprefix \
    HOME=/config

RUN dpkg --add-architecture i386 \
    && if [ -f /etc/apt/sources.list.d/ubuntu.sources ]; then \
         sed -i '/^Components:/ s/$/ universe multiverse/' /etc/apt/sources.list.d/ubuntu.sources; \
       fi \
    && if [ -f /etc/apt/sources.list ]; then \
         sed -i -E '/^deb / s/ main( restricted)?$/& universe multiverse/' /etc/apt/sources.list; \
       fi \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates curl cabextract \
       wine wine32 wine64 winetricks \
       xvfb x11vnc openbox supervisor \
       novnc websockify xdotool wmctrl \
       python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/test-bed
COPY docker/supervisord.conf /etc/supervisor/conf.d/test-bed.conf
COPY scripts/ /opt/test-bed/scripts/
RUN chmod +x /opt/test-bed/scripts/*.sh \
    && mkdir -p /config /workspace /installers /artifacts

EXPOSE 6080

HEALTHCHECK --interval=30s --timeout=5s --start-period=90s --retries=3 \
  CMD curl -fsS http://127.0.0.1:6080/vnc.html >/dev/null || exit 1

ENTRYPOINT ["/opt/test-bed/scripts/entrypoint.sh"]
CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/supervisord.conf"]
