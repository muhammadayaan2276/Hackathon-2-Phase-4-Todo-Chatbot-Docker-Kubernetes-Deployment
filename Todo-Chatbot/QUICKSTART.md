# Quick Start Guide - Todo-Chatbot Minikube Deployment

## ⚡ 5-Minute Deployment

### Step 1: Start Minikube
```bash
minikube start --memory=4096 --cpus=2
```

### Step 2: Build Docker Images
```bash
# Frontend
cd frontend
docker build -t todo-frontend:latest .
cd ..

# Backend
cd backend
docker build -t todo-backend:latest .
cd ..
```

### Step 3: Load Images to Minikube
```bash
minikube image load todo-frontend:latest
minikube image load todo-backend:latest
```

### Step 4: Deploy with Helm
```bash
helm install todo-app ./Todo-Chatbot --namespace todo --create-namespace
```

### Step 5: Access Application

**Get Minikube IP:**
```bash
minikube ip
```

**Option A - NodePort (Easiest):**
- Frontend: `http://<minikube-ip>:30000`
- Backend: `http://<minikube-ip>:30001`

**Option B - Ingress:**
1. Add to hosts file: `<minikube-ip> todo.local`
2. Access: http://todo.local

## 🚀 One-Command Deployment

**Windows:**
```bash
Todo-Chatbot\deploy.bat
```

**Linux/Mac:**
```bash
./Todo-Chatbot/deploy.sh
```

## ✅ Verify Deployment

```bash
# Check pods
kubectl get pods -n todo

# Check services
kubectl get services -n todo

# Check ingress
kubectl get ingress -n todo
```

## 🔍 View Logs

```bash
# Frontend logs
kubectl logs -f deployment/todo-app-frontend -n todo

# Backend logs
kubectl logs -f deployment/todo-app-backend -n todo
```

## 🗑️ Undeploy

```bash
# Using script
Todo-Chatbot\undeploy.bat    # Windows
./Todo-Chatbot/undeploy.sh   # Linux/Mac

# Manual
helm uninstall todo-app -n todo
```

## 📋 Default Configuration

| Component | Port | Access |
|-----------|------|--------|
| Frontend | 3000 | NodePort 30000 |
| Backend | 8000 | NodePort 30001 |
| PostgreSQL | 5432 | Internal only |

## 🆘 Troubleshooting

**Pods not starting?**
```bash
kubectl describe pod <pod-name> -n todo
kubectl logs <pod-name> -n todo
```

**Images not found?**
```bash
minikube image ls | grep todo
minikube image load todo-frontend:latest
minikube image load todo-backend:latest
```

**Need help?**
- Full guide: `Todo-Chatbot/DEPLOYMENT.md`
- README: `Todo-Chatbot/README.md`

---

**That's it! Your Todo-Chatbot is now running on Minikube! 🎉**
