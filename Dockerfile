FROM nginx:alpine

COPY index.html RULES.md DECISION-MAP.md /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=5s --retries=3 --start-period=3s \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
