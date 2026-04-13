FROM alpine:latest

# Installer les dépendances minimales
RUN apk add --no-cache ca-certificates curl tzdata \
    && rm -rf /var/cache/apk/*

# Télécharger la dernière version de Xray (automatique)
ARG TARGETARCH
RUN ARCH=${TARGETARCH:-amd64} \
    && XRAY_VERSION=$(curl -s https://api.github.com/repos/XTLS/Xray-core/releases/latest | grep tag_name | cut -d '"' -f 4) \
    && curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/\( {XRAY_VERSION}/Xray-linux- \){ARCH}.zip \
    && unzip /tmp/xray.zip -d /usr/local/bin/ \
    && chmod +x /usr/local/bin/xray \
    && rm /tmp/xray.zip

# Copier ta configuration
COPY config.json /etc/xray/config.json

# Port requis par Cloud Run (HTTP)
EXPOSE 8080

# Point d'entrée
CMD ["/usr/local/bin/xray", "run", "-c", "/etc/xray/config.json"]
