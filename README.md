# Cloud-Native Guestbook - Multi-Tier Web Application Deployment

This project involves deploying a frontend web application that interacts with a backend database, requiring you to manage state, networking, and configuration within a local cluster.

**Objective:** Deploy a resilient, scalable, two-tier application (Frontend and Database) on a local Kubernetes cluster to demonstrate mastery of K8s architecture and primitives.

---

## Requirements

- AWS account with access and secret key
- AWS CLI
- Terraform installed on the local machine

---

## Setup Instructions

- Clone the repo

  ```bash
  git clone https://github.com/PhilipOyelegbin/cloud-native-guestbook.git
  cd cloud-native-guestbook
  ```

### Phase 1: Infrastructure Setup

- Create a `terraform.tfvars` from the example file `terraform.tfvars.example`

- Create the infrastcurture using the commnd below

  ```bash
  cd terraform
  ssh-keygen -t rsa -N ""     # create ssh key
  terraform init
  terraform validate
  terraform plan
  terraform apply -auto-approve
  ```

### Phase 2: Cluster Orchestration

- Run the command to start minikube

  ```bash
  sudo usermod -aG docker $USER && newgrp docker
  minikube start -d docker
  minikube addons enable ingress
  minikube addons enable ingress-dns
  ```

### Phase 3: Application Deployment

Logout of the server and run the command below to copy the files to the server

```bash
cd ..
scp -i id_rsa ./kubernetes/* ubuntu@<EC2-PUBLIC-IP>:/home/ubuntu
```

1. Deploy the namespace `kubectl apply -f namespace.yml`
2. Deploy the configmap `kubectl apply -f configmap.yml`
3. Deploy the volume `kubectl apply -f volume.yml`
4. Deploy the secret `kubectl apply -f secret.yml`
5. Deploy the deployment `kubectl apply -f deployment.yml`
6. Deploy the service `kubectl apply -f service.yml`
7. (Optional) Deploy the ingress `kubectl apply -f ingress.yml`

> If running node port use the command `kubectl port-forward --address 0.0.0.0 -n guestbook svc/nobzoapi-service 30007:80` to maps port 30007 on the EC2 host to port 80 on your service.

> If running ingress use the command `kubectl port-forward --address 0.0.0.0 -n ingress-nginx service/ingress-nginx-controller 8080:80` to forward the port to your EC2 public IP.

> Do not forget to allow the port on UFW using the command `sudo ufw allow <PORT>`

---
