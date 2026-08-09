#!/bin/bash

set -e

mkdir -p /etc/nginx/ssl
# -subj carries no UID: $USER is not defined inside the container, so an
# empty UID= made openssl warn on every boot. CN is what matters here - it
# has to match DOMAIN_NAME for the certificate to cover the site.
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
	-keyout /etc/nginx/ssl/inception.key \
	-out /etc/nginx/ssl/inception.crt \
	-subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=${DOMAIN_NAME}"

exec nginx -g "daemon off;"