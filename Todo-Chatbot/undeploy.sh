#!/bin/bash
# Undeploy script for Todo-Chatbot
# This script removes the Todo-Chatbot deployment from Minikube

set -e

echo "============================================"
echo "Todo-Chatbot Undeployment Script"
echo "============================================"
echo ""

# Uninstall Helm chart
echo "Uninstalling Helm release..."
helm uninstall todo-app -n todo
echo ""

# Wait for pods to terminate
echo "Waiting for pods to terminate..."
sleep 5
echo ""

# Delete namespace (optional)
read -p "Do you want to delete the 'todo' namespace? (y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Deleting namespace..."
    kubectl delete namespace todo
fi
echo ""

# Clean up Docker images (optional)
read -p "Do you want to remove Docker images from Minikube? (y/n): " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Removing Docker images..."
    minikube image rm todo-frontend:latest
    minikube image rm todo-backend:latest
fi
echo ""

echo "============================================"
echo "Undeployment Complete!"
echo "============================================"
echo ""
echo "To redeploy, run: ./deploy.sh"
echo ""
