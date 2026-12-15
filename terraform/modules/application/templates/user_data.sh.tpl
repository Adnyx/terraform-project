#!/bin/bash
# Exécuté une seule fois, au premier démarrage de l'instance (Amazon Linux 2023)
dnf install -y nginx

cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head><title>${project} - ${env}</title></head>
<body style="font-family: sans-serif; text-align: center; margin-top: 15%;">
  <h1>${project} - ${env}</h1>
</body>
</html>
HTML

systemctl enable --now nginx
