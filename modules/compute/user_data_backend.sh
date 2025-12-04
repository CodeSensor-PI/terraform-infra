#!/bin/bash
set -e

echo "Atualizando sistema..."
apt-get update
apt-get upgrade -y

echo "Instalando Docker..."
apt-get install -y curl
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

echo "Instalando Docker Compose..."
curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

echo "Adicionando usuário ubuntu ao grupo docker..."
usermod -aG docker ubuntu

echo "Docker instalado com sucesso!"
