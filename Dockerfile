FROM ghcr.io/appleboy/drone-lambda:1.4.4@sha256:e554cf9e47bc4973b199db3c0296779b244ecddae3874b8f22450a940f06ac78

RUN apk add --no-cache jq curl

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
