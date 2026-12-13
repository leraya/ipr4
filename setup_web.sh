#!/bin/bash
# Запускается на vm-1 и vm-2: простой HTTP-сервер на порту 80
sudo mkdir -p /srv/web
echo "Hello from $(hostname)" | sudo tee /srv/web/index.html
printf '[Service]\nExecStart=/usr/bin/python3 -m http.server 80 --directory /srv/web\nRestart=always\n[Install]\nWantedBy=multi-user.target\n' | sudo tee /etc/systemd/system/web.service
sudo systemctl daemon-reload
sudo systemctl enable --now web
