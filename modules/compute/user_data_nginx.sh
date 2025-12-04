#!/bin/bash
set -e

echo "Atualizando sistema..."
apt-get update
apt-get upgrade -y

echo "Instalando Nginx..."
apt-get install -y nginx

echo "Iniciando Nginx..."
systemctl start nginx
systemctl enable nginx

echo "Nginx instalado e iniciado com sucesso!"
