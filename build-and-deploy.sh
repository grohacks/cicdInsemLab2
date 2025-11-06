#!/bin/bash

# Travel Booking Platform Build and Deployment Script

echo "Starting build and deployment of Travel Booking Platform..."

# Check if Docker is installed
if ! command -v docker &> /dev/null
then
    echo "Docker could not be found. Please install Docker and try again."
    exit 1
fi

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null
then
    echo "kubectl could not be found. Please install kubectl and try again."
    exit 1
fi

# Check if Kubernetes cluster is accessible
echo "Checking Kubernetes cluster connectivity..."
if ! kubectl cluster-info &> /dev/null
then
    echo "Kubernetes cluster is not accessible. Please ensure your cluster is running and kubectl is configured correctly."
    exit 1
fi

echo "Kubernetes cluster is accessible."

# Build the Docker images
echo "Building Docker images..."

echo "Building frontend image..."
docker build -t travel-booking-frontend:latest -f Dockerfile.frontend .

if [ $? -eq 0 ]; then
    echo "Frontend image built successfully."
else
    echo "Failed to build frontend image."
    exit 1
fi

echo "Building backend image..."
docker build -t travel-booking-backend:latest -f Dockerfile.backend .

if [ $? -eq 0 ]; then
    echo "Backend image built successfully."
else
    echo "Failed to build backend image."
    exit 1
fi

# Apply the deployment manifest
echo "Applying Kubernetes deployment manifest..."
kubectl apply -f fullstack-deployment.yaml

if [ $? -eq 0 ]; then
    echo "Deployment manifest applied successfully."
else
    echo "Failed to apply deployment manifest."
    exit 1
fi

# Wait for deployments to be ready
echo "Waiting for deployments to be ready..."
kubectl wait --for=condition=available --timeout=600s deployment/mysql deployment/backend deployment/frontend -n travel-booking

if [ $? -eq 0 ]; then
    echo "All deployments are ready."
else
    echo "Deployments did not become ready within the timeout period."
    exit 1
fi

# Display service information
echo "Deployment completed successfully!"
echo ""
echo "Service Information:"
kubectl get services -n travel-booking
echo ""
echo "Pod Information:"
kubectl get pods -n travel-booking
echo ""
echo "Access the application using the LoadBalancer service shown above."
echo "If using Minikube, run: minikube service frontend -n travel-booking"