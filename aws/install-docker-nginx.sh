#!/bin/bash
set -euxo pipefail
# Add Docker's official GPG key:
export DEBIAN_FRONTEND=noninteractive
sudo apt update
sudo apt upgrade -y
sudo apt install ca-certificates curl -y
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sudo systemctl enable --now docker
sudo systemctl --no-pager status docker
sudo usermod -aG docker ubuntu
sudo systemctl is-active docker
sudo docker --version

APP_DIR=/home/ubuntu/docker/html
mkdir -p "$APP_DIR"
cat <<EOF > "$APP_DIR/index.html"
<html>
  <body>
    <h1 align="center">Hello from Docker container Running on port 8080</h1>
  </body>
</html>
EOF

sudo docker run -d \
-p 8080:80 \
--name nginx-webserver \
--restart unless-stopped \
-v $APP_DIR:/usr/share/nginx/html:ro \
nginx:latest

sudo apt-get install  nginx -y
sudo tee /var/www/html/index.html > /dev/null <<EOF
<html>
  <body>
    <h1 align="center">Hello from EC2 Running on port 80</h1>
  </body>
</html>
EOF

