#!/bin/bash

echo "================================================"
echo "Starting Minikube Cluster Deployment"
echo "================================================"

# Start Minikube
echo "Starting Minikube..."
minikube start --driver=docker --cpus=2 --memory=3072

# Wait for Minikube to be ready
echo "Waiting for Minikube to be ready..."
kubectl wait --for=condition=Ready nodes --all --timeout=300s

echo ""
echo "================================================"
echo "Deploying ConfigMaps"
echo "================================================"
kubectl apply -f mysql-configmap.yaml
kubectl get configmap

echo ""
echo "================================================"
echo "Deploying Persistent Volume and Claim"
echo "================================================"
kubectl apply -f mysql-pv.yaml
kubectl apply -f mysql-pvc.yaml
kubectl get pv
kubectl get pvc

echo ""
echo "================================================"
echo "Deploying MySQL Database"
echo "================================================"
kubectl apply -f mysql-deployment.yaml
echo "Waiting for MySQL to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/mysql

#echo ""
#echo "================================================"
#echo "Deploying Jenkins Server"
#echo "================================================"
#kubectl apply -f jenkins-deployment.yaml
#echo "Waiting for Jenkins to be ready..."
#kubectl wait --for=condition=available --timeout=300s deployment/jenkins

#echo ""
#echo "================================================"
#echo "Deploying Nexus Server"
#echo "================================================"
#kubectl apply -f nexus-deployment.yaml
#echo "Waiting for Nexus to be ready..."
#kubectl wait --for=condition=available --timeout=300s deployment/nexus

echo ""
echo "================================================"
echo "Deploying Web Application"
echo "================================================"
kubectl apply -f webapp-deployment.yaml
echo "Waiting for webapp to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/helloworld-webapp

echo ""
echo "================================================"
echo "Deployment Status Summary"
echo "================================================"

echo ""
echo "ConfigMaps:"
kubectl get configmap

echo ""
echo "Persistent Volumes:"
kubectl get pv

echo ""
echo "Persistent Volume Claims:"
kubectl get pvc

echo ""
echo "Deployments:"
kubectl get deployments

echo ""
echo "Pods:"
kubectl get pods

echo ""
echo "Services:"
kubectl get services

echo ""
echo "================================================"
echo "Access URLs"
echo "================================================"
MINIKUBE_IP=$(minikube ip)
echo "Jenkins: http://$MINIKUBE_IP:30080"
echo "Nexus: http://$MINIKUBE_IP:30081"
echo "Web App: http://$MINIKUBE_IP:30090/api/hello"
echo ""
echo "To get Jenkins initial admin password, run:"
echo "kubectl exec -it \$(kubectl get pods -l app=jenkins -o jsonpath='{.items[0].metadata.name}') -- cat /var/jenkins_home/secrets/initialAdminPassword"

echo ""
echo "================================================"
echo "Deployment Complete!"
echo "================================================"