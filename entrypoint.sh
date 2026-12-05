#!/bin/sh
set -e
PORT="${PORT:-3000}"
UUID="${UUID:-11111111-2222-4333-8444-555555555555}"
WSPATH="${WSPATH:-/${UUID%%-*}}"
cat > /tmp/config.json <<EOF
{
  "log": {"loglevel": "warning"},
  "inbounds": [
    {
      "port": ${PORT},
      "listen": "0.0.0.0",
      "protocol": "vless",
      "settings": {
        "clients": [{"id": "${UUID}"}],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": {"path": "${WSPATH}"}
      },
      "sniffing": {"enabled": true, "destOverride": ["http", "tls"]}
    }
  ],
  "outbounds": [
    {"protocol": "freedom", "tag": "direct"},
    {"protocol": "blackhole", "tag": "blocked"}
  ]
}
EOF
echo "starting vless-ws on port ${PORT} path ${WSPATH}"
exec /usr/local/bin/xray run -c /tmp/config.json
