#!/bin/bash

sudo apt update -y
sudo apt install nginx -y
sudo systemctl start nginx
sudo chmod 777 /etc/nginx/conf.d
sudo echo "server {
        listen 80;
        server_name localhost;

        location / {
            proxy_pass http://localhost:3000/;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        }
    }" > /etc/nginx/sites-enabled/default

curl -sL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install nodejs -y
sudo apt install npm -y

TOKEN=`curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600"`

sudo git clone https://github.com/udayvarmora07/job-application-form.git
cd ../../job-application-form/
sudo npm install
sudo npm install pm2 -g
sudo echo "MYSQL_HOST='terraform-20250704050038421800000003.cbwaeykesql2.ap-south-1.rds.amazonaws.com'
            MYSQL_USER='root'
            MYSQL_PASSWORD='Root1234'
            MYSQL_DATABASE='job_application_form'" > .env
pm2 start server.js