FROM ghcr.io/xtls/xray-core:latest
COPY config.json /etc/xray/config.json
EXPOSE 3000
CMD ["run","-c","/etc/xray/config.json"]
