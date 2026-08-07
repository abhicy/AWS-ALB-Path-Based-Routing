#!/bin/bash

apt update -y

apt install nginx -y

systemctl enable nginx

systemctl start nginx

mkdir -p /var/www/html/register

cat <<EOF > /var/www/html/register/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
</head>
<body style="text-align:center; font-family:Arial; margin-top:100px;">
<h1>Welcome to Project 1</h1>
<h2>EC2 Instance 3</h2>
<h3>Register Page</h3>
<p>This page is served through the Application Load Balancer.</p>
</body>
</html>
EOF

systemctl restart nginx