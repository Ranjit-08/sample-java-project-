#!/bin/bash
yum install -y git nodejs npm

mkdir -p /var/backend
cd /var/backend

cat << 'EOF' > server.js
<BACKEND CODE HERE>
EOF

npm install express mysql2

cat << 'SERVICE' > /etc/systemd/system/backend.service
[Unit]
Description=Backend Service
After=network.target

[Service]
ExecStart=/usr/bin/node /var/backend/server.js
Restart=always
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable backend
systemctl start backend
