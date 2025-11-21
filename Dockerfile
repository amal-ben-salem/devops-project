# ----------------------------
# Stage 1: Builder
# ----------------------------
FROM node:18 AS builder

# Définir le répertoire de travail
WORKDIR /app

# Copier les fichiers package.json et package-lock.json
COPY package*.json ./

# Installer les dépendances
RUN npm install

# Copier le reste des fichiers du projet
COPY . .

# Étape "build" (ici juste un echo, car projet simple)
RUN npm run build

# ----------------------------
# Stage 2: Image finale
# ----------------------------
FROM node:18-alpine

# Définir le répertoire de travail
WORKDIR /app

# Copier uniquement les fichiers nécessaires depuis le builder
COPY --from=builder /app .

# Exposer le port sur lequel l'API va tourner
EXPOSE 3000

# Commande pour démarrer l'application
CMD ["node", "index.js"]
