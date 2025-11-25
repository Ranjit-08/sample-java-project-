#!/bin/bash
yum update -y
yum install -y git nodejs npm

mkdir -p /var/frontend
cd /var/frontend

# Create frontend app
cat << 'EOF' > server.js
const express = require('express');
const app = express();

app.get('/', (req, res) => {
    res.send("Frontend is running successfully!");
});

app.listen(3000, () => {
    console.log("Frontend running on port 3000");
});
EOF

npm install express

# Create service
cat << 'SERVICE' > /etc/systemd/system/frontend.service
[Unit]
Description=Frontend Service
After=network.target

[Service]
ExecStart=/usr/bin/node /var/frontend/server.js
Restart=always
User=root

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable frontend
systemctl start frontend
