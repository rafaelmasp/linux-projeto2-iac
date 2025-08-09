#!/bin/bash

# Atualizar o servidor
echo "Atualizando o servidor..."
apt-get update -y
apt-get upgrade -y

# Instalar Apache e Unzip
echo "Instalando Apache e Unzip..."
apt-get install apache2 unzip -y

# Baixar e extrair a aplicação
echo "Baixando a aplicação..."
cd /tmp
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip -O /tmp/main.zip

# Verificar se o download foi bem-sucedido
if [ ! -f "/tmp/main.zip" ]; then
    echo "Erro: Download falhou!"
    exit 1
fi

echo "Extraindo arquivos..."
unzip -o /tmp/main.zip -d /tmp/

# Copiar arquivos para o diretório do Apache (limpa conteúdo anterior)
echo "Copiando arquivos para /var/www/html..."
rm -rf /var/www/html/*
cp -R /tmp/linux-site-dio-main/* /var/www/html/

# Reiniciar Apache (opcional, para garantir)
systemctl restart apache2

echo "Concluído! A aplicação está disponível no servidor Apache."
