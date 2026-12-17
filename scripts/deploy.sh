#!/bin/bash
# Se placer a l'interieur du depot
cd "$(dirname "$0")/.." || exit 1
# Recuperer les dernieres modifications du depot
git pull
# Reconstruire l'image docker
docker build -t projet-final .
# Supprimer l ancien conteneur s il existe
docker rm -f site 2>/dev/null
# Lancer le nouveau conteneur sur le port 8081
docker run -d --name site -p 8081:80 projet-final
# Laisser le temps au serveur de démarrer
sleep 2
# Verifier que le site repond
if curl -sf http://localhost:8081 > /dev/null; then
    echo "Déploiement réussi"
else
    echo "Echec du deploiement"
    exit 1
fi
