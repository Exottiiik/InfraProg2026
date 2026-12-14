#!/bin/bash
set -euo pipefail

dnf install -y nginx

cat > /usr/share/nginx/html/index.html <<'HTML'
<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <title>${page_text}</title>
</head>
<body>
  <h1>${page_text}</h1>
</body>
</html>
HTML

systemctl enable --now nginx
