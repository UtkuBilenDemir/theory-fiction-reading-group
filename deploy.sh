#!/bin/sh
set -eu

HOST="65.21.63.103"
STAGING="/home/ubd/theory-fiction-site"
WEBROOT="/var/www/theory-fiction.utkubilen.de"
URL="https://theory-fiction.utkubilen.de/"

rsync -az --delete --delete-excluded \
  --include "/assets/***" \
  --include "/index.html" \
  --include "/404.html" \
  --include "/robots.txt" \
  --include "/sitemap.xml" \
  --exclude "*" \
  ./ "${HOST}:${STAGING}/"

ssh "$HOST" \
  "sudo -n rsync -a --delete '${STAGING}/' '${WEBROOT}/' && \
   sudo -n chown -R www-data:www-data '${WEBROOT}'"

curl --fail --silent --show-error --head "$URL" >/dev/null
printf 'Deployed and verified: %s\n' "$URL"
