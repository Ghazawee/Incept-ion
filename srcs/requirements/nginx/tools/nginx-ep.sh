#!/bin/sh

CERT_DIR="/etc/nginx/ssl"
CERT_FILE="${CERT_DIR}/${DOMAIN_NAME}.crt"
KEY_FILE="${CERT_DIR}/${DOMAIN_NAME}.key"

if [ -f "$CERT_FILE" ] && [ -f "$KEY_FILE" ]; then
    echo "SSL certificates already exist."
else
    echo "Generating SSL certificates for ${DOMAIN_NAME} ..."

    openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
        -keyout "$KEY_FILE" \
        -out "$CERT_FILE" \
        -subj "/C=US/ST=State/L=City/O=Organization/OU=Department/CN=${DOMAIN_NAME}"
    
    echo "SSL certificates generated successfully!"
fi

exec nginx -g 'daemon off;'