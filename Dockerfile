FROM ghcr.io/appleboy/drone-lambda:1.4.5@sha256:de51ba43f4f8564678dc743f87daa8009c9f97cba8f18dd61221ecfbf0ead16e

RUN apk add --no-cache jq curl

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
