#  Kubernetes Production Deployment on Amazon EKS

##  Overview

This project demonstrates a production-grade Kubernetes deployment platform on Amazon EKS using modern cloud-native deployment practices.

The platform includes:

* Helm-based deployments
* NGINX Ingress Controller
* Horizontal Pod Autoscaler
* ConfigMaps
* Kubernetes Secrets
* Rolling Updates
* Jenkins CI/CD integration

---

#  Architecture Overview

Developer pushes code to GitHub.

Jenkins automatically:

1. Builds Docker image
2. Pushes image to Amazon ECR
3. Updates Helm values
4. Deploys application to Amazon EKS

Traffic enters through:

NGINX Ingress Controller

which routes requests to:

Kubernetes Service → Application Pods

Scaling is handled automatically through HPA.

Configuration is managed using ConfigMaps and Secrets.

![Kubernetes-Production-Deployment-on-Amazon-EKS](architecture/diagram.png)


---

#  Core Features

## Helm Charts

Provides reusable, version-controlled Kubernetes deployments.

---

## NGINX Ingress

Centralized ingress and traffic management.

---

## Horizontal Pod Autoscaler

Automatically scales workloads based on demand.

---

## ConfigMaps

Externalized application configuration.

---

## Kubernetes Secrets

Secure storage of credentials and sensitive data.

---

## Rolling Updates

Zero-downtime application deployments.

---

#  Technology Stack

* Amazon EKS
* Terraform
* Helm
* Jenkins
* Docker
* Kubernetes
* Amazon ECR

---

#  Setup Steps

## Clone Repository

```bash
git clone https://github.com/yourusername/eks-production-deployment.git
```

## Provision Infrastructure

```bash
cd terraform

terraform init

terraform apply
```

## Configure kubectl

```bash
aws eks update-kubeconfig \
--region us-east-1 \
--name eks-production-cluster
```

## Install NGINX Ingress

```bash
kubectl apply -f kubernetes/ingress-nginx/
```

## Install Metrics Server

```bash
kubectl apply -f kubernetes/metrics-server/
```

## Deploy Application

```bash
helm install app ./helm/app-chart
```

---

#  Trade-Offs

## Strengths

* Production-ready architecture
* Scalable deployment model
* Reusable Helm configuration
* Secure secret management
* Automated scaling

---

## Limitations

* Higher operational complexity
* Additional EKS cost
* Helm learning curve
* Requires Kubernetes expertise

---

#  Why This Project Matters

Many Kubernetes projects demonstrate deployment.

This project demonstrates operation.

It showcases:

* Cloud-native architecture
* Production deployment patterns
* Scalability engineering
* Kubernetes best practices
* Platform engineering principles

These are the same patterns used by modern engineering teams running applications at scale.
