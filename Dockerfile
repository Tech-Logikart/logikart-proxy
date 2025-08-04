# Dockerfile pour le proxy Nominatim LOGIKART
FROM node:18-alpine

# Créer le dossier de l'application
WORKDIR /app

# Copier les fichiers nécessaires
COPY proxy-nominatim.js ./

# Installer les dépendances
RUN npm install express node-fetch cors

# Exposer le port utilisé par le serveur
EXPOSE 3000

# Commande pour démarrer le serveur proxy
CMD ["node", "proxy-nominatim.js"]
