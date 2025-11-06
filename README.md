# Travel Booking Platform - Full Stack Application

This is a complete Travel Booking Platform application with frontend, backend, and database components, ready for deployment on Kubernetes.

## Application Structure

- **Frontend**: React application with Vite build tool
- **Backend**: Spring Boot Java application
- **Database**: MySQL

## Prerequisites

- Docker
- Kubernetes cluster (Minikube, EKS, GKE, AKS, etc.)
- kubectl CLI
- Git

## Key Modifications Made

1. **Frontend API Calls**: Updated all API calls to use relative paths instead of hardcoded localhost URLs
2. **Nginx Configuration**: Enhanced nginx configuration to properly proxy API requests to the backend service
3. **Backend Configuration**: Updated application.properties to use environment variables for database configuration
4. **Dockerfiles**: Created optimized Dockerfiles for both frontend and backend
5. **Kubernetes Deployment**: Created comprehensive Kubernetes deployment manifest

## Directory Structure

```
TRAVEL_BOOKING_PLATFORM/
├── TravelSathi/              # Backend Spring Boot application
│   ├── src/
│   │   └── main/
│   │       ├── java/com/example/TravelSathi/
│   │       │   ├── controller/
│   │       │   ├── Entity/
│   │       │   ├── Repository/
│   │       │   ├── Service/
│   │       │   └── Config/
│   │       └── resources/
│   │           └── application.properties
│   ├── pom.xml
│   ├── Dockerfile.backend
│   └── ...
├── travelsathi-frontend/     # Frontend React application
│   ├── src/
│   │   ├── pages/
│   │   ├── components/
│   │   ├── assets/
│   │   └── ...
│   ├── package.json
│   ├── index.html
│   ├── nginx.conf
│   ├── Dockerfile.frontend
│   └── ...
├── fullstack-deployment.yaml # Kubernetes deployment manifest
└── README.md
```

## Building and Running Locally

### Frontend

1. Navigate to the frontend directory:
   ```bash
   cd travelsathi-frontend
   ```

2. Install dependencies:
   ```bash
   npm install
   ```

3. Start the development server:
   ```bash
   npm run dev
   ```

### Backend

1. Navigate to the backend directory:
   ```bash
   cd TravelSathi
   ```

2. Build and run the application:
   ```bash
   ./mvnw spring-boot:run
   ```

## Dockerization

### Building Docker Images

1. Build the frontend image:
   ```bash
   docker build -t travel-booking-frontend:latest -f Dockerfile.frontend .
   ```

2. Build the backend image:
   ```bash
   docker build -t travel-booking-backend:latest -f Dockerfile.backend .
   ```

## Kubernetes Deployment

### Deploying to Kubernetes

1. Apply the Kubernetes manifest:
   ```bash
   kubectl apply -f fullstack-deployment.yaml
   ```

2. Check the status of deployments:
   ```bash
   kubectl get deployments -n travel-booking
   ```

3. Check the status of services:
   ```bash
   kubectl get services -n travel-booking
   ```

4. Check the status of pods:
   ```bash
   kubectl get pods -n travel-booking
   ```

### Accessing the Application

After deployment, the services will be available:

- **Frontend**: LoadBalancer service (typically accessible via EXTERNAL-IP)
- **Backend**: ClusterIP service (internal access only)
- **MySQL**: ClusterIP service (internal access only)

To access the frontend application:
1. Get the external IP of the frontend service:
   ```bash
   kubectl get services -n travel-booking
   ```
2. Access `http://<EXTERNAL-IP>` in your browser

If using Minikube, you can use:
```bash
minikube service frontend -n travel-booking
```

## Configuration

The application can be configured using environment variables:

- **Database Configuration**:
  - `DB_URL`: Database connection URL (default: jdbc:mysql://mysql:3306/travelvibe)
  - `DB_USERNAME`: Database username (default: root)
  - `DB_PASSWORD`: Database password (default: sirisha)

## Scaling

To scale the deployments, you can use:

```bash
# Scale backend replicas
kubectl scale deployment backend --replicas=3 -n travel-booking

# Scale frontend replicas
kubectl scale deployment frontend --replicas=3 -n travel-booking
```

## Monitoring

To view logs:

```bash
# View backend logs
kubectl logs -l app=backend -n travel-booking

# View frontend logs
kubectl logs -l app=frontend -n travel-booking

# View MySQL logs
kubectl logs -l app=mysql -n travel-booking
```

## Troubleshooting

1. **Check if all pods are running**:
   ```bash
   kubectl get pods -n travel-booking
   ```

2. **Check service endpoints**:
   ```bash
   kubectl get endpoints -n travel-booking
   ```

3. **Check application logs**:
   ```bash
   kubectl logs -l app=frontend -n travel-booking
   kubectl logs -l app=backend -n travel-booking
   ```

## Cleanup

To remove all resources:

```bash
kubectl delete namespace travel-booking
```

This will remove all deployments, services, and persistent volumes associated with the application.