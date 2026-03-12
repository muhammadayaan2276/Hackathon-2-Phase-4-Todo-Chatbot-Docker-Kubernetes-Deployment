@echo off
REM Undeploy script for Todo-Chatbot
REM This script removes the Todo-Chatbot deployment from Minikube

echo ============================================
echo Todo-Chatbot Undeployment Script
echo ============================================
echo.

REM Uninstall Helm chart
echo Uninstalling Helm release...
helm uninstall todo-app -n todo
echo.

REM Wait for pods to terminate
echo Waiting for pods to terminate...
timeout /t 5 /nobreak >nul
echo.

REM Delete namespace (optional)
set /p DELETE_NAMESPACE="Do you want to delete the 'todo' namespace? (y/n): "
if /i "%DELETE_NAMESPACE%"=="y" (
    echo Deleting namespace...
    kubectl delete namespace todo
)
echo.

REM Clean up Docker images (optional)
set /p CLEAN_IMAGES="Do you want to remove Docker images from Minikube? (y/n): "
if /i "%CLEAN_IMAGES%"=="y" (
    echo Removing Docker images...
    minikube image rm todo-frontend:latest
    minikube image rm todo-backend:latest
)
echo.

echo ============================================
echo Undeployment Complete!
echo ============================================
echo.
echo To redeploy, run: deploy.bat
echo.

endlocal
