FROM nginx:1.30.9-alpine

RUN apk upgrade --no-cache busybox busybox-binsh ssl_client

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY *.pdf /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
    CMD wget -q -O /dev/null http://127.0.0.1/health || exit 1
