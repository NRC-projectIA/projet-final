Projet Final : Site de musée fictif
Ce dépôt contient le projet final du module. Nous avons créé un site web pour un musée fictif (composé de trois pages : accueil, contact et œuvres) et nous l'avons déployé sur un serveur Linux via Docker.

Structure du dépôt
site/ : tous les fichiers HTML du site (index.html, contact.html, oeuvres.html).

Dockerfile : le fichier pour construire l'image Docker basée sur Apache et PHP.

.dockerignore : pour éviter d'envoyer des fichiers inutiles (comme .git) dans l'image.

scripts/deploy.sh : notre script pour déployer le site en une seule commande.

scripts/stats.sh : notre script pour lire les logs et voir la fréquentation.

.github/workflows/docker.yml : vérification automatique qui construit l'image Docker à chaque pull request.

Comment installer et lancer le projet (sur un serveur neuf)
Voici les étapes pour cloner et lancer le projet :

Cloner le dépôt :

bash
mkdir -p ~/serveur && cd ~/serveur
git clone https://github.com/NRC-projectIA/projet-final.git
cd projet-final
Configurer le nom de domaine local :

bash
echo "127.0.0.1 nrc.test" | sudo tee -a /etc/hosts
Lancer le premier déploiement :

bash
./scripts/deploy.sh
Vérifier que le site tourne :

bash
curl http://nrc.test:8081
