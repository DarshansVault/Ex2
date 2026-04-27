FROM nginx:alpine

LABEL maintainer="you@example.com"
LABEL version="1.0"
LABEL description="Server Status Dashboard with Healthcheck"

COPY nginx.conf /etc/nginx/nginx.conf
COPY html/ /usr/share/nginx/html/

# Install curl for healthcheck
RUN apk add --no-cache curl

HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
  CMD curl -f http://localhost/ || exit 1