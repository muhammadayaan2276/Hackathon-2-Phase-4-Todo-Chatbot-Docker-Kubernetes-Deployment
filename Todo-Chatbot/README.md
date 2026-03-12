# Todo-Chatbot Helm Chart

A Helm chart for deploying the Todo-Chatbot application on Kubernetes/Minikube. This application consists of:

- **Frontend**: Next.js React application (Port 3000)
- **Backend**: FastAPI Python application (Port 8000)
- **Database**: PostgreSQL 15 (Port 5432)

## Chart Structure

```
Todo-Chatbot/
├── Chart.yaml                      # Chart metadata
├── values.yaml                     # Configuration values
├── DEPLOYMENT.md                   # Detailed deployment guide
├── deploy.sh                       # Linux/Mac deployment script
├── deploy.bat                      # Windows deployment script
├── undeploy.sh                     # Linux/Mac undeployment script
├── undeploy.bat                    # Windows undeployment script
└── templates/
    ├── deployment-frontend.yaml    # Frontend deployment
    ├── deployment-backend.yaml     # Backend deployment
    ├── deployment-postgresql.yaml  # PostgreSQL deployment
    ├── service-frontend.yaml       # Frontend service
    ├── service-backend.yaml        # Backend service
    ├── service-postgresql.yaml     # PostgreSQL service
    ├── ingress.yaml                # Ingress configuration
    ├── secrets-backend.yaml        # Backend secrets
    ├── secrets-postgresql.yaml     # PostgreSQL secrets
    ├── pvc-postgresql.yaml         # PostgreSQL persistent storage
    ├── serviceaccount.yaml         # Service account
    ├── hpa.yaml                    # Horizontal Pod Autoscaler
    ├── httproute.yaml              # Gateway API HTTPRoute
    ├── _helpers.tpl                # Template helpers
    ├── NOTES.txt                   # Post-installation notes
    └── tests/
        └── test-connection.yaml    # Connection tests
```

## Prerequisites

- Kubernetes 1.19+
- Helm 3.2.0+
- Minikube (for local development)

## Installation

### Quick Start (Minikube)

1. **Start Minikube**:
   ```bash
   minikube start --memory=4096 --cpus=2
   ```

2. **Build and load Docker images**:
   ```bash
   # Frontend
   cd frontend
   docker build -t todo-frontend:latest .
   minikube image load todo-frontend:latest

   # Backend
   cd ../backend
   docker build -t todo-backend:latest .
   minikube image load todo-backend:latest
   ```

3. **Deploy using script**:
   ```bash
   # Windows
   deploy.bat

   # Linux/Mac
   ./deploy.sh
   ```

   Or manually:
   ```bash
   helm install todo-app ./Todo-Chatbot --namespace todo --create-namespace
   ```

## Configuration

The following table lists the configurable parameters of the Todo-Chatbot chart and their default values.

### Global Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `replicaCount` | Number of replicas for frontend/backend | `1` |
| `image.frontend.repository` | Frontend Docker image repository | `todo-frontend` |
| `image.frontend.tag` | Frontend Docker image tag | `latest` |
| `image.backend.repository` | Backend Docker image repository | `todo-backend` |
| `image.backend.tag` | Backend Docker image tag | `latest` |
| `image.postgresql.repository` | PostgreSQL Docker image repository | `postgres` |
| `image.postgresql.tag` | PostgreSQL Docker image tag | `15` |

### Service Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `service.frontend.type` | Frontend service type | `NodePort` |
| `service.frontend.port` | Frontend service port | `3000` |
| `service.frontend.nodePort` | Frontend NodePort | `30000` |
| `service.backend.type` | Backend service type | `NodePort` |
| `service.backend.port` | Backend service port | `8000` |
| `service.backend.nodePort` | Backend NodePort | `30001` |
| `service.postgresql.type` | PostgreSQL service type | `ClusterIP` |
| `service.postgresql.port` | PostgreSQL service port | `5432` |

### Environment Variables

#### Backend

| Parameter | Description | Default |
|-----------|-------------|---------|
| `backend.env.DATABASE_URL` | PostgreSQL connection string | `postgresql://user:password@todo-app-postgresql:5432/todo_db` |
| `backend.env.BETTER_AUTH_SECRET` | JWT secret key | `your-super-secret-jwt-key-change-in-production` |
| `backend.env.OPENROUTER_API_KEY` | OpenRouter API key (optional) | `""` |

#### Frontend

| Parameter | Description | Default |
|-----------|-------------|---------|
| `frontend.env.NODE_ENV` | Node environment | `production` |
| `frontend.env.NEXT_PUBLIC_API_URL` | Backend API URL | `http://todo-app-backend:8000` |

### PostgreSQL Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `postgresql.enabled` | Enable PostgreSQL | `true` |
| `postgresql.auth.postgresPassword` | PostgreSQL admin password | `password` |
| `postgresql.auth.username` | PostgreSQL username | `user` |
| `postgresql.auth.password` | PostgreSQL user password | `password` |
| `postgresql.auth.database` | PostgreSQL database name | `todo_db` |
| `postgresql.persistence.enabled` | Enable persistent storage | `true` |
| `postgresql.persistence.size` | Persistent volume size | `1Gi` |
| `postgresql.persistence.storageClass` | Storage class name | `standard` |

### Ingress Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `ingress.enabled` | Enable ingress | `true` |
| `ingress.className` | Ingress class name | `nginx` |
| `ingress.hosts[0].host` | Ingress hostname | `todo.local` |
| `ingress.hosts[0].paths[0].path` | Frontend path | `/` |
| `ingress.hosts[0].paths[1].path` | Backend API path | `/api` |

### Resource Limits

| Parameter | Description | Default |
|-----------|-------------|---------|
| `resources.frontend.limits.cpu` | Frontend CPU limit | `500m` |
| `resources.frontend.limits.memory` | Frontend memory limit | `512Mi` |
| `resources.backend.limits.cpu` | Backend CPU limit | `500m` |
| `resources.backend.limits.memory` | Backend memory limit | `512Mi` |
| `resources.postgresql.limits.cpu` | PostgreSQL CPU limit | `500m` |
| `resources.postgresql.limits.memory` | PostgreSQL memory limit | `512Mi` |

## Accessing the Application

### Via Ingress (Recommended)

1. Add to hosts file:
   - Windows: `C:\Windows\System32\drivers\etc\hosts`
   - Linux/Mac: `/etc/hosts`

   ```
   <minikube-ip> todo.local
   ```

2. Access:
   - Frontend: http://todo.local
   - Backend API: http://todo.local/api

### Via NodePort

- Frontend: http://<minikube-ip>:30000
- Backend API: http://<minikube-ip>:30001

### Via Port Forward

```bash
# Frontend
kubectl port-forward svc/todo-app-frontend 3000:3000 -n todo

# Backend
kubectl port-forward svc/todo-app-backend 8000:8000 -n todo
```

## Testing

Run Helm test hooks:

```bash
helm test todo-app -n todo
```

## Monitoring

### View Logs

```bash
# Frontend
kubectl logs -f deployment/todo-app-frontend -n todo

# Backend
kubectl logs -f deployment/todo-app-backend -n todo

# PostgreSQL
kubectl logs -f deployment/todo-app-postgresql -n todo
```

### Check Status

```bash
kubectl get pods -n todo
kubectl get services -n todo
kubectl get ingress -n todo
```

## Upgrade

```bash
helm upgrade todo-app ./Todo-Chatbot -n todo
```

## Uninstall

```bash
# Using script (Windows)
undeploy.bat

# Using script (Linux/Mac)
./undeploy.sh

# Manual
helm uninstall todo-app -n todo
kubectl delete namespace todo
```

## Troubleshooting

### Common Issues

1. **ImagePullBackOff**: Ensure images are loaded into Minikube
   ```bash
   minikube image load todo-frontend:latest
   minikube image load todo-backend:latest
   ```

2. **Pending Pods**: Check storage class
   ```bash
   kubectl get storageclass
   ```

3. **Ingress Not Working**: Enable ingress addon
   ```bash
   minikube addons enable ingress
   ```

### Debug Commands

```bash
# Describe pod
kubectl describe pod <pod-name> -n todo

# Check events
kubectl get events -n todo --sort-by='.lastTimestamp'

# Exec into container
kubectl exec -it <pod-name> -n todo -- /bin/bash
```

## Security Considerations

- Change default passwords in `values.yaml` before production deployment
- Use Kubernetes Secrets for sensitive data
- Enable network policies for pod-to-pod communication
- Regularly update Docker images with security patches

## Production Deployment

For production deployment:

1. Use a private container registry
2. Configure proper resource limits based on load testing
3. Enable horizontal pod autoscaling
4. Set up monitoring and alerting
5. Configure backup for PostgreSQL data
6. Use TLS for ingress
7. Implement proper secrets management

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License.

## Support

For issues and questions:
- Check the [DEPLOYMENT.md](DEPLOYMENT.md) guide
- Review application logs
- Check Kubernetes events
- Open an issue on the repository
