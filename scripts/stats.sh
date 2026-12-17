#!/bin/bash
# Nom du conteneur: argument ou site par défaut
CONTENEUR=${1:-site}
# Verifier que le conteneur existe
if ! docker inspect "$CONTENEUR" > /dev/null 2>&1; then
    echo "Erreur : le conteneur '$CONTENEUR' n'existe pas"
    exit 1
fi
# Lire le journal du conteneur
LOG=$(docker logs "$CONTENEUR" 2>/dev/null)
# Vérifier qu'il y a des visites
if ! echo "$LOG" | grep -q "GET"; then
    echo "Erreur : le conteneur n'a reçu aucune visite"
    exit 1
fi
# Nombre de requetes
echo "Requêtes : $(echo "$LOG" | grep -c 'GET')"
# Nombre d'erreurs 404
echo "Erreurs 404 : $(echo "$LOG" | grep -c ' 404 ')"
# IP la plus active
echo "IP la plus active : $(echo "$LOG" | cut -d' ' -f1 | sort | uniq -c | sort -rn | head -1 | awk '{print $2}')"
# Page la plus demandée
echo "Page la plus demandée : $(echo "$LOG" | grep 'GET' | cut -d'"' -f2 | cut -d' ' -f2 | sort | uniq -c | sort -rn | head -1 | awk '{print $2}')"
