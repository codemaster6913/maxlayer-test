FROM alpine:3.20
RUN apk add --no-cache curl unzip ca-certificates && curl -L -o /tmp/x.zip https://github.com/XTLS/Xray-core/releases/download/v25.8.3/Xray-linux-64.zip && unzip /tmp/x.zip -d /usr/local/bin xray && chmod +x /usr/local/bin/xray && rm /tmp/x.zip
COPY config.json /config.json
EXPOSE 3000
CMD ["/usr/local/bin/xray","run","-c","/config.json"]
