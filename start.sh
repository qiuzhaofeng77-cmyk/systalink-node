#!/bin/sh
PORT="${PORT:-3000}"
WSPATH="${WSPATH:-/syst77}"
cat > /tmp/xray.json <<EOF
{"log":{"loglevel":"warning"},"inbounds":[{"port":10086,"listen":"127.0.0.1","protocol":"vless","settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"$WSPATH"}}},{"port":$PORT,"listen":"0.0.0.0","protocol":"vless","settings":{"clients":[{"id":"$UUID"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"$WSPATH"}}}],"outbounds":[{"protocol":"freedom"}]}
EOF
/usr/local/bin/xray run -c /tmp/xray.json &
if [ -n "$CF_TOKEN" ]; then
  while true; do /usr/local/bin/cloudflared tunnel --no-autoupdate run --token "$CF_TOKEN"; sleep 5; done &
fi
if [ -n "$KOMARI_TOKEN" ]; then
  while true; do /usr/local/bin/komari-agent -e http://jeffrey77.duckdns.org -t "$KOMARI_TOKEN"; sleep 10; done &
fi
wait
