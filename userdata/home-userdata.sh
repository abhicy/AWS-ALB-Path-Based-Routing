#!/bin/bash

apt update -y

apt install nginx -y

systemctl enable nginx

systemctl start nginx

cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Home</title>
</head>
<body style="text-align:center; font-family:Arial; margin-top:100px;">
<h1>Welcome to Project 1</h1>
<h2>EC2 Instance 1</h2>
<h3>Home Page</h3>
<p>This server was configured automatically using EC2 User Data.</p>
</body>
</html>
EOF

systemctl restart nginx