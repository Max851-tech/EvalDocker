FROM debian:latest

# Mettre à jour le système et installer les outils de base
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Créer le fichier de configuration env dans /root
RUN echo "KEY=12345" > /root/env

# Définir le répertoire de travail
WORKDIR /root

# Exposer un port (optionnel)
EXPOSE 80

# Commande par défaut
CMD ["bash"]
