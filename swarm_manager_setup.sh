#!/bin/bash
set -e
# update system packages
sudo apt update
# install docker engin
sudo apt remove -y $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)     
# add docker's official GPG key:
sudo apt update
sudo apt install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
# add the repository to apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
EOF
# install docker engine and plugs
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
# enable to start docker
sudo systemctl enable docker
sudo systemctl start docker
# check docker status
sudo systemctl status docker
# replace manager-ip with the actual ip address
read -r -p "Please enter your MANAGER_IP:" MANAGER_IP
if [ -z "$MANAGER_IP" ]
then
        echo "Error:Manager IP cannot be empty"
        exit 1
fi
sudo docker swarm init --advertise-addr $MANAGER_IP
echo "Manager setup completed successfully!"
