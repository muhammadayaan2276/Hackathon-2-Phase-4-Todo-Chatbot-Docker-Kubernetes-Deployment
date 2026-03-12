@echo off
REM Todo-Chatbot Minikube Deployment Script for Windows
REM This script automates the deployment of Todo-Chatbot to Minikube

setlocal enabledelayedexpansion

echo ============================================
echo Todo-Chatbot Minikube Deployment Script
echo ============================================
echo.

REM Check if Minikube is running
echo [1/8] Checking Minikube status...
minikube status >nul 2>&1
if %errorlevel% neq 0 (
    echo Minikube is not running. Starting Minikube...
    minikube start --memory=4096 --cpus=2
    if %errorlevel% neq 0 (
        echo ERROR: Failed to start Minikube
        exit /b 1
    )
) else (
    echo Minikube is already running
)
echo.

REM Enable ingress addon
echo [2/8] Enabling Ingress addon...
minikube addons enable ingress
echo.

REM Build Docker images
echo [3/8] Building Frontend Docker image...
cd frontend
docker build -t todo-frontend:latest .
if %errorlevel% neq 0 (
    echo ERROR: Failed to build frontend image
    cd ..
    exit /b 1
)
cd ..
echo.

echo [4/8] Building Backend Docker image...
cd backend
docker build -t todo-backend:latest .
if %errorlevel% neq 0 (
    echo ERROR: Failed to build backend image
    cd ..
    exit /b 1
)
cd ..
echo.

REM Load images into Minikube
echo [5/8] Loading images into Minikube...
minikube image load todo-frontend:latest
minikube image load todo-backend:latest
echo.

REM Check if Helm release exists
echo [6/8] Checking Helm release...
helm status todo-app -n todo >nul 2>&1
if %errorlevel% equ 0 (
    echo Helm release exists. Upgrading...
    helm upgrade todo-app ./Todo-Chatbot --namespace todo
) else (
    echo Creating new Helm release...
    helm install todo-app ./Todo-Chatbot --namespace todo --create-namespace
)
if %errorlevel% neq 0 (
    echo ERROR: Helm deployment failed
    exit /b 1
)
echo.

REM Wait for deployment
echo [7/8] Waiting for pods to be ready...
timeout /t 10 /nobreak >nul
kubectl wait --for=condition=ready pod -l app.kubernetes.io/instance=todo-app -n todo --timeout=120s
echo.

REM Get deployment status
echo [8/8] Getting deployment status...
echo.
echo ============================================
echo Deployment Status
echo ============================================
kubectl get pods -n todo
echo.
kubectl get services -n todo
echo.
kubectl get ingress -n todo
echo.

REM Get Minikube IP
for /f "tokens=*" %%i in ('minikube ip') do set MINIKUBE_IP=%%i

echo ============================================
echo Access URLs
echo ============================================
echo.
echo Option 1: Via Ingress (Add to hosts file first)
echo   Add this line to C:\Windows\System32\drivers\etc\hosts:
echo   %MINIKUBE_IP% todo.local
echo.
echo   Then access:
echo   Frontend: http://todo.local
echo   Backend API: http://todo.local/api
echo.
echo Option 2: Via NodePort
echo   Frontend: http://%MINIKUBE_IP%:30000
echo   Backend API: http://%MINIKUBE_IP%:30001
echo.
echo Option 3: Via Port Forward
echo   Run these commands in separate terminals:
echo   kubectl port-forward svc/todo-app-frontend 3000:3000 -n todo
echo   kubectl port-forward svc/todo-app-backend 8000:8000 -n todo
echo.
echo   Then access:
echo   Frontend: http://localhost:3000
echo   Backend API: http://localhost:8000
echo.
echo ============================================
echo Deployment Complete!
echo ============================================
echo.
echo To view logs:
echo   kubectl logs -f deployment/todo-app-frontend -n todo
echo   kubectl logs -f deployment/todo-app-backend -n todo
echo.
echo To uninstall:
echo   helm uninstall todo-app -n todo
echo.

endlocal
