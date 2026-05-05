#!/bin/bash
# 1. Instalar Docker y Docker Compose si no existen
if ! [ -x "$(command -v docker)" ]; then
    sudo apt-get update
    sudo apt-get install -y docker.io docker-compose
    sudo usermod -aG docker vagrant
fi

# 2. Gestionar el repositorio de código (Simulación de despliegue)
REPO_DIR="/home/vagrant/webfusion-site"
REPO_URL="https://github.com/TU_USUARIO/TU_REPO.git"

if [ ! -d "$REPO_DIR" ]; then
    git clone $REPO_URL $REPO_DIR
else
    cd $REPO_DIR && git pull origin main
fi

# 3. Levantar los contenedores
cd $REPO_DIR
sudo docker-compose up -d