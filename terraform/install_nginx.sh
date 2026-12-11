#!/bin/bash

dnf update -y
dnf install nginx -y

systemctl enable nginx
systemctl start nginx

echo "<h1>Nginx is successfully running on EC2!</h1>" > /usr/share/nginx/html/index.html
