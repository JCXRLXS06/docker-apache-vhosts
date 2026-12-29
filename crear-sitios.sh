#!/usr/bin/env bash
# Genera la configuración de Apache y una página para cada dominio indicado.
set -euo pipefail
[ $# -gt 0 ] || { echo "Uso: $0 dominio1 [dominio2 ...]" >&2; exit 1; }
for d in "$@"; do
    [[ $d =~ ^[a-z0-9]([a-z0-9.-]*[a-z0-9])?$ ]] || { echo "Dominio no válido: $d" >&2; exit 1; }
done
mkdir -p vhosts sites
for d in "$@"; do
    mkdir -p "sites/$d"
    [ -f "sites/$d/index.html" ] || echo "<h1>$d</h1>" > "sites/$d/index.html"
    cat > "vhosts/$d.conf" <<CONF
<VirtualHost *:80>
    ServerName $d
    DocumentRoot /var/www/$d
    <Directory /var/www/$d>
        Require all granted
    </Directory>
</VirtualHost>
CONF
    echo "Listo: $d"
done
