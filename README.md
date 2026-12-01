# projetfinal
# projet-final

Déploiement d'un site web de musée fictif avec GitHub, Linux et Docker.
Le site (pages d'accueil, de contact et des œuvres) est livré dans une image Docker, lancé dans un conteneur sur un serveur Linux, et mis à jour avec un script.

## Structure du dépôt

- `site/` : les pages du site (`index.html`, `contact.html`, `oeuvres.html`)
- `Dockerfile` : la recette de l'image (Apache et PHP, avec le site copié dedans)
- `.dockerignore` : les fichiers que Docker n'envoie pas dans l'image
- `scripts/deploy.sh` : met à jour et relance le site
- `scripts/stats.sh` : affiche la fréquentation du site

## Installer sur un serveur neuf

1. Cloner le dépôt :
   ```bash
   mkdir -p ~/serveur && cd ~/serveur
   git clone https://github.com/NRC-projectIA/projet-final.git
   cd projet-final
   ```
2. Ajouter le domaine local :
   ```bash
   echo "127.0.0.1 <votre-equipe>.test" | sudo tee -a /etc/hosts
   ```
3. Premier déploiement :
   ```bash
   ./scripts/deploy.sh
   ```
4. Vérifier que le site répond :
   ```bash
   curl http://<votre-equipe>.test:8081
   ```

## Les scripts

### `scripts/deploy.sh`
Met le site à jour en une commande : il récupère les dernières modifications avec Git, reconstruit l'image, remplace le conteneur `site` sur le port 8081, puis vérifie avec `curl` que le site répond. Il affiche « Déploiement réussi », ou un message d'échec suivi de `exit 1`.

### `scripts/stats.sh`
Analyse le journal du conteneur (`docker logs site`) et affiche le nombre de requêtes, le nombre d'erreurs 404, l'IP la plus active et la page la plus demandée. Il s'arrête avec un message clair si le conteneur n'existe pas ou n'a reçu aucune visite.

## Le Dockerfile

- `FROM php:8.4-apache` : image de départ avec Apache et PHP
- `COPY site/ /var/www/html/` : copie le dossier `site/` dans le dossier publié par Apache
- `EXPOSE 80` : documente que le site répond sur le port 80 du conteneur
