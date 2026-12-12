#!/usr/bin/env bash
set -euo pipefail

# Vérifier les ressources nécessaires dans le contexte du projet.
kubectl --context k3d-iot get namespace argocd >/dev/null
kubectl --context k3d-iot -n argocd get service argocd-server >/dev/null

# Afficher les informations de connexion et ouvrir l'accès local.
printf 'Login : admin\nURL : https://localhost:8080\n'
echo "Utilisez le mot de passe configuré pour le compte admin."
echo "Ne stockez jamais ce mot de passe en clair dans Git."
echo "Appuyez sur Ctrl+C pour arrêter le port-forward."
kubectl --context k3d-iot -n argocd port-forward svc/argocd-server 8080:443
