FROM alpine:latest

RUN apk add git go python3 \
    && cd /tmp \
    && git clone https://github.com/dmcdo/oauth2-proxy.git \
    && cd oauth2-proxy \
    && go build -o oauth2-proxy . \
    && mv oauth2-proxy /usr/local/bin \
    && cd .. \
    && rm -r oauth2-proxy \
    && apk del git go

COPY oauth2-proxy-watcher /usr/local/bin/oauth2-proxy-watcher

ENTRYPOINT ["/usr/local/bin/oauth2-proxy-watcher"]
