FROM nginx:alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY miniboard.html /usr/share/nginx/html/index.html
COPY logo.svg /usr/share/nginx/html/logo.svg

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --retries=3 --start-period=10s \
  CMD wget --spider -q http://localhost:80/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
