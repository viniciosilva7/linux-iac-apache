#!/bin/bash

echo "Atualizando o servidor..."

apt-get update
apt-get upgrade -y

echo "Instalando o apache..."

apt-get install apache2 -y

echo "Instalando o unzip..."

apt-get install unzip -y

echo "Baixando aplicaçâo na pasta /tmp..."

cd /tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

echo "Descompactando aplicação na pasta /tmp..."

unzip main.zip

echo "Movendo os arquivos da aplicação na pasta padrão do apache..."

cd linux-site-dio-main
mv * /var/www/html

echo "Excluindo pastas zip..."

cd /tmp
rm -rf main.zip
rm -rf linux-site-dio-main


