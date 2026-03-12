# Todo-Chatbot Helm Chart Deployment Guide

This guide will help you deploy the Todo-Chatbot application to your local Minikube cluster using Helm.

## Prerequisites

- [Minikube](https://minikube.sigs.k8s.io/docs/start/) installed and running
- [Helm](https://helm.sh/docs/intro/install/) v3.x installed
- [Docker](https://docs.docker.com/get-docker/) installed
- Backend and Frontend Docker images built

## Quick Start

### 1. Start Minikube

```bash
minikube start --memory=4096 --cpus=2
```

### 2. Enable Ingress Addon (Optional but Recommended)

```bash
minikube addons enable ingress
```

### 3. Build Docker Images

```bash
# Build frontend image
cd frontend
docker build -t todo-frontend:latest .

# Build backend image
cd ../backend
docker build -t todo-backend:latest .
```

### 4. Load Images into Minikube

```bash
# Load frontend image
minikube image load todo-frontend:latest

# Load backend image
minikube image load todo-backend:latest
```

### 5. Deploy with Helm

```bash
# Create namespace and deploy
helm install todo-app ./Todo-Chatbot --namespace todo --create-namespace
```

### 6. Check Deployment Status

```bash
# Check pods
kubectl get pods -n todo

# Check services
kubectl get services -n todo

# Check ingress
kubectl get ingress -n todo
```

### 7. Access the Application

#### Option A: Via Ingress (Recommended)

1. Get Minikube IP:
   ```bash
   minikube ip
   ```

2. Add to hosts file:
   - **Windows**: `C:\Windows\System32\drivers\etc\hosts`
   - **Linux/Mac**: `/etc/hosts`
   
   Add this line:
   ```
   <minikube-ip> todo.local
   ```

3. Access the application:
   - Frontend: http://todo.local
   - Backend API: http://todo.local/api

#### Option B: Via NodePort

- Frontend: http://<minikube-ip>:30000
- Backend API: http://<minikube-ip>:30001

Get minikube IP:
```bash
minikube ip
```

#### Option C: Via Port Forward

```bash
# Frontend
kubectl port-forward svc/todo-app-frontend 3000:3000 -n todo

# Backend (in another terminal)
kubectl port-forward svc/todo-app-backend 8000:8000 -n todo
```

Then access:
- Frontend: http://localhost:3000
- Backend API: http://localhost:8000

## Configuration

### Environment Variables

Edit `Todo-Chatbot/values.yaml` to configure:

#### Backend Environment Variables
```yaml
backend:
  env:
    DATABASE_URL: "postgresql://user:password@todo-app-postgresql:5432/todo_db"
    BETTER_AUTH_SECRET: "your-secret-key"
    OPENROUTER_API_KEY: "your-api-key"
```

#### Frontend Environment Variables
```yaml
frontend:
  env:
    NEXT_PUBLIC_API_URL: "http://todo-app-backend:8000"
    NODE_ENV: "production"
```

### Resource Limits

Adjust resource limits in `values.yaml`:
```yaml
resources:
  frontend:
    limits:
      cpu: 500m
      memory: 512Mi
  backend:
    limits:
      cpu: 500m
      memory: 512Mi
```

## Running Tests

Run Helm test hooks:
```bash
helm test todo-app -n todo
```

## Monitoring

### View Logs

```bash
# Frontend logs
kubectl logs -f deployment/todo-app-frontend -n todo

# Backend logs
kubectl logs -f deployment/todo-app-backend -n todo

# PostgreSQL logs
kubectl logs -f deployment/todo-app-postgresql -n todo
```

### Check Events

```bash
kubectl get events -n todo --sort-by='.lastTimestamp'
```

## Troubleshooting

### Pod Not Starting

1. Check pod status:
   ```bash
   kubectl describe pod <pod-name> -n todo
   ```

2. Check logs:
   ```bash
   kubectl logs <pod-name> -n todo
   ```

### Image Pull Errors

Make sure images are loaded into Minikube:
```bash
minikube image ls | grep todo
```

If not found, rebuild and reload:
```bash
minikube image load todo-frontend:latest
minikube image load todo-backend:latest
```

### Database Connection Issues

Check PostgreSQL is running:
```bash
kubectl get pods -n todo | grep postgresql
```

Test database connection:
```bash
kubectl exec -it deployment/todo-app-backend -n todo -- python -c "import os; print(os.getenv('DATABASE_URL'))"
```

## Upgrade

To upgrade the deployment after making changes:

```bash
helm upgrade todo-app ./Todo-Chatbot -n todo
```

## Uninstall

```bash
# Uninstall Helm chart
helm uninstall todo-app -n todo

# Delete namespace (optional)
kubectl delete namespace todo
```

## Clean Up

```bash
# Stop Minikube
minikube stop

# Delete Minikube cluster (optional)
minikube delete
```

## Additional Resources

- [Helm Documentation](https://helm.sh/docs/)
- [Minikube Documentation](https://minikube.sigs.k8s.io/docs/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)

## Support

For issues or questions, please check:
- Application logs
- Kubernetes events
- Helm chart values configuration
