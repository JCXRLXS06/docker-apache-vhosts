#!/usr/bin/env bash
# Genera virtual hosts HTTPS (certificado autofirmado) con redirección y cabeceras de seguridad.
set -euo pipefail
cd "$(dirname "$0")"
[ $# -gt 0 ] || { echo "Uso: $0 dominio1 [dominio2 ...]" >&2; exit 1; }
for d in "$@"; do
    [[ $d =~ ^[a-z0-9]([a-z0-9.-]*[a-z0-9])?$ ]] || { echo "Dominio no válido: $d" >&2; exit 1; }
done
mkdir -p vhosts sites certs
for d in "$@"; do
    mkdir -p "sites/$d"
    [ -f "sites/$d/index.html" ] || echo "<h1>$d</h1>" > "sites/$d/index.html"
    [ -f "certs/$d.crt" ] || openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
        -subj "/CN=$d" -addext "subjectAltName=DNS:$d" \
        -keyout "certs/$d.key" -out "certs/$d.crt" 2>/dev/null
    cat > "vhosts/$d.conf" <<CONF
<VirtualHost *:80>
    ServerName $d
    Redirect permanent / https://$d:8443/
</VirtualHost>

<VirtualHost *:443>
    ServerName $d
    DocumentRoot /var/www/$d
    SSLEngine on
    SSLCertificateFile /etc/apache2/certs/$d.crt
    SSLCertificateKeyFile /etc/apache2/certs/$d.key
    Header always set X-Content-Type-Options "nosniff"
    Header always set X-Frame-Options "DENY"
    Header always set Referrer-Policy "no-referrer"
    <Directory /var/www/$d>
        Options -Indexes
        Require all granted
    </Directory>
</VirtualHost>
CONF
    echo "Listo: https://$d:8443"
done
