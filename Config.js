{
  "inbounds": [{
    "port": 8080,
    "protocol": "vless",
    "settings": {
      "clients": [{
        "id": "1b1ae757-d4ce-4d42-8b7a-9101e8d7b8ef",          // génère avec uuidgen ou v2rayN
        "flow": "xtls-rprx-vision"     // ou "" si pas de Reality
      }]
    },
    "streamSettings": {
      "network": "ws",
      "security": "tls",
      "wsSettings": {
        "path": "/@Fm_606"                  // change ce path pour plus de stealth
      }
    }
  }],
  "outbounds": [{
    "protocol": "freedom"
  }]
}
