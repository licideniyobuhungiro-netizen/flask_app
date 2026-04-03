# Utilise une image Python légère
FROM python:3.10-slim

# Définit le dossier de travail dans le conteneur
WORKDIR /app

# Copie le fichier des dépendances
COPY requirements.txt .

# Installe les dépendances sans garder de cache (plus léger)
RUN pip install --no-cache-dir -r requirements.txt

# Copie tout le reste du code local vers le conteneur
COPY . .

# Informe Docker que le conteneur écoute sur le port 5000
EXPOSE 5000

# Commande de lancement de l'application
CMD ["python", "app.py"]