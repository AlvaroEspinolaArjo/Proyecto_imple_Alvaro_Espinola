#!/bin/bash

echo "Actualizando paquetes..."
sudo apt update -y

echo "Instalando git..."
sudo apt install -y git

echo "Instalando Docker..."
if ! command -v docker &> /dev/null
then
    curl -fsSL https://get.docker.com | sudo sh
fi

echo "Instalando Docker Compose..."
sudo apt install -y docker-compose-plugin

echo "Levantando contenedores..."
cd /vagrant || exit 1
sudo docker compose up -d

REPO_URL="https://github.com/TUUSUARIO/TUREPO.git"
DESTINO="/home/vagrant/webfusion-site"

echo "Clonando repo..."
if [ ! -d "$DESTINO" ]; then
    git clone $REPO_URL $DESTINO || echo "ERROR: repo privado o URL incorrecta"
else
    cd $DESTINO && git pull
fi

echo "Copiando archivos..."
if [ -d "$DESTINO" ]; then
    sudo docker cp $DESTINO/. wordpress_app:/var/www/html/
fi

echo "FIN PROVISION"
