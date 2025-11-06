@echo off
REM Travel Booking Platform Build and Deployment Script for Windows

echo Starting build and deployment of Travel Booking Platform...

REM Check if Docker is installed
where docker >nul 2>nul
if %errorlevel% neq 0 (
    echo Docker could not be found. Please install Docker and try again.
    exit /b 1
)

REM Check if kubectl is installed
where kubectl >nul 2>nul
if %errorlevel% neq 0 (
    echo kubectl could not be found. Please install kubectl and try again.
    exit /b 1
)

REM Check if Kubernetes cluster is accessible
echo Checking Kubernetes cluster connectivity...
kubectl cluster-info >nul 2>nul
if %errorlevel% neq 0 (
    echo Kubernetes cluster is not accessible. Please ensure your cluster is running and kubectl is configured correctly.
    exit /b 1
)

echo Kubernetes cluster is accessible.

REM Build the Docker images
echo Building Docker images...

echo Building frontend image...
docker build -t travel-booking-frontend:latest -f Dockerfile.frontend .

if %errorlevel% equ 0 (
    echo Frontend image built successfully.
) else (
    echo Failed to build frontend image.
    exit /b 1
)

echo Building backend image...
docker build -t travel-booking-backend:latest -f Dockerfile.backend .

if %errorlevel% equ 0 (
    echo Backend image built successfully.
) else (
    echo Failed to build backend image.
    exit /b 1
)

REM Apply the deployment manifest
echo Applying Kubernetes deployment manifest...
kubectl apply -f fullstack-deployment.yaml

if %errorlevel% equ 0 (
    echo Deployment manifest applied successfully.
) else (
    echo Failed to apply deployment manifest.
    exit /b 1
)

REM Wait for deployments to be ready
echo Waiting for deployments to be ready...
kubectl wait --for=condition=available --timeout=600s deployment/mysql deployment/backend deployment/frontend -n travel-booking

if %errorlevel% equ 0 (
    echo All deployments are ready.
) else (
    echo Deployments did not become ready within the timeout period.
    exit /b 1
)

REM Display service information
echo Deployment completed successfully!
echo.
echo Service Information:
kubectl get services -n travel-booking
echo.
echo Pod Information:
kubectl get pods -n travel-booking
echo.
echo Access the application using the LoadBalancer service shown above.
echo If using Minikube, run: minikube service frontend -n travel-booking

pause