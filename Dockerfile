FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates bash jq python3 && \
    curl -fsSL -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v26.11.9/Xray-linux-64.zip && \
    unzip -o /tmp/xray.zip xray -d /usr/local/bin && chmod +x /usr/local/bin/xray && \
    curl -fsSL -o /usr/local/bin/komari-agent https://github.com/komari-monitor/komari-agent/releases/download/1.6.20/komari-agent-linux-amd64 && chmod +x /usr/local/bin/komari-agent && \
    curl -fsSL -o /usr/local/bin/cloudflared https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 && chmod +x /usr/local/bin/cloudflared
COPY start.sh /start.sh
RUN chmod +x /start.sh
CMD ["/bin/sh","/start.sh"]
