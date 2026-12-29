# 🐳 Apache multisitio en Docker con HTTPS

Un comando genera cada sitio con certificado, redirección a HTTPS y cabeceras de seguridad.

```mermaid
flowchart LR
  U[Cliente] -->|8080| R[Redirección] --> S
  U -->|8443| S[Apache + PHP 8.3] --> A[sitio 1]
  S --> B[sitio 2]
```

## Uso
```bash
./crear-sitios.sh web1.local web2.local
docker compose up -d --build
curl -k --resolve web1.local:8443:127.0.0.1 https://web1.local:8443
```

## Hardening incluido
- Sin listado de directorios ni versión del servidor
- `TRACE` desactivado y PHP sin anunciarse
- Cabeceras `nosniff`, `DENY` y `no-referrer`
- Claves privadas fuera de Git

Los certificados son autofirmados: sirven para laboratorio, no para producción.
