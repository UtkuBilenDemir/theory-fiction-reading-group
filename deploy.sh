#!/bin/sh
set -eu

HOST="65.21.63.103"
STAGING="/home/ubd/theory-fiction-site"
WEBROOT="/var/www/theory-fiction.utkubilen.de"
URL="https://theory-fiction.utkubilen.de/"

rsync -az --delete \
  --exclude ".git" \
  --exclude ".DS_Store" \
  ./ "${HOST}:${STAGING}/"

ssh "$HOST" \
  "sudo -n rsync -a --delete '${STAGING}/' '${WEBROOT}/' && \
   sudo -n chown -R www-data:www-data '${WEBROOT}'"

curl --fail --silent --show-error --head "$URL" >/dev/null
printf 'Deployed and verified: %s\n' "$URL"
