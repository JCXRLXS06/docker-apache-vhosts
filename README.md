# 🐳 Apache en Docker con virtual hosts

```bash
./crear-sitios.sh web1.local web2.local
docker compose up -d
curl -H "Host: web2.local" http://localhost:8080
```
