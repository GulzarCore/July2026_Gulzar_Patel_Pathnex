# Pathnex DevOps - Day 02 Assignment

## Objectives

- Provision AWS infrastructure using Terraform
- Configure EC2 using Ansible
- Deploy an application on Kubernetes
- Build and run a Docker image
- Create a shell script to check disk usage

---

## Project Structure

```
Day02-12-July-2026/
├── ansible/
├── docker/
├── kubernetes/
├── shell/
└── terraform/
```

---

## Terraform

Provisioned AWS infrastructure including:

- VPC
- Internet Gateway
- Public Subnet
- Route Table
- Security Group
- EC2 Instance

Files:

- `provider.tf`
- `variables.tf`
- `main.tf`
- `outputs.tf`

---

## Ansible

Configured the EC2 instance by:

- Installing Nginx
- Starting the Nginx service
- Enabling Nginx on boot

Files:

- `inventory`
- `nginx.yml`

Run:

```bash
ansible-playbook -i inventory nginx.yml
```

---

## Kubernetes

Created an Nginx Deployment with **2 replicas**.

File:

- `deployment.yaml`

Commands:

```bash
kubectl apply -f deployment.yaml
kubectl get deployments
kubectl get pods
```

---

## Docker

Tasks completed:

- Pulled Ubuntu image
- Created Dockerfile
- Built Docker image
- Ran Docker container

Commands:

```bash
docker build -t pathnex-ubuntu .
docker run --rm pathnex-ubuntu
```

---

## Shell Script

Created a script to display disk usage.

File:

- `disk_usage.sh`

Run:

```bash
chmod +x disk_usage.sh
./disk_usage.sh
```

---

## Technologies Used

- Terraform
- AWS EC2
- Ansible
- Kubernetes (Amazon EKS)
- Docker
- Bash
