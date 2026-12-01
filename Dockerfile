# Part de l'image officielle PHP 8.4 avec le serveur Apache
FROM php:8.4-apache

# Indique que le conteneur écoute sur le port 80
EXPOSE 80

# Copie le contenu du dossier site/ dans le dossier publié par Apache
COPY site/ /var/www/html/