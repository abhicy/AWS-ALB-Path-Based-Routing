#!/bin/bash

apt update -y

apt install nginx -y

systemctl enable nginx

systemctl start nginx

mkdir -p /var/www/html/images

cat <<EOF > /var/www/html/images/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Images</title>
</head>
<body style="text-align:center; font-family:Arial; margin-top:100px;">
<h1>Welcome to Project 1</h1>
<h2>EC2 Instance 2</h2>
<h3>Images Page</h3>
<p>This page is served through the Application Load Balancer.</p>
</body>
</html>
EOF

systemctl restart nginx