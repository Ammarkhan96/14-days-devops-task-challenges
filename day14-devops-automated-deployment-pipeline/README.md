
# DevOps Automated Deployment Pipeline

## Overview

A practical DevOps project demonstrating application
containerization, automated testing, CI/CD and
Kubernetes deployment.

## Technologies

- Python Flask
- Docker
- Git and GitHub
- GitHub Actions
- Kubernetes
- Terraform
- AWS S3

## Architecture

Developer -> GitHub -> GitHub Actions -> Tests
-> Docker Build -> Kubernetes

Terraform is used to define AWS infrastructure.

## Features

- Flask application with health endpoint
- Automated application tests
- Docker image creation
- GitHub Actions CI pipeline
- Kubernetes deployment with two replicas
- Kubernetes readiness and liveness probes
- Terraform-managed S3 storage configuration

## Local Setup

```bash
git clone <YOUR_REPOSITORY_URL>
cd DevOps-Automated-Deployment-Pipeline

pip install -r app/requirements.txt
python -m pytest -q
```

## Docker

```bash
docker build -t devops-final-app:1.0 .
docker run -p 5000:5000 devops-final-app:1.0
```

## Kubernetes

```bash
kubectl apply -f k8s/
kubectl get pods
kubectl get services
```

## Terraform

```bash
cd terraform
terraform init
terraform fmt
terraform validate
terraform plan -var="bucket_name=YOUR_UNIQUE_BUCKET_NAME"
```

## Learning Outcomes

- Understanding Terraform state and modules
- AWS infrastructure fundamentals
- Docker image building
- CI pipeline automation
- Kubernetes deployments and services
- Infrastructure as Code

