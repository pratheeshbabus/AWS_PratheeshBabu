# Tutedude AWS Terraform Assignment

**Submitted by:** Pratheesh Babu  
**AWS Region:** ap-south-1 (Mumbai)

## Project Overview

This assignment demonstrates AWS infrastructure provisioning and application deployment using Terraform, Docker, Amazon ECR, Amazon ECS and an Application Load Balancer.

The assignment is divided into three parts.

## Part 1 – Flask and Express on a Single EC2 Instance

- Provision one EC2 instance using Terraform.
- Deploy the Flask backend on port 5000.
- Deploy the Express frontend on port 3000.
- Use Docker containers to run both applications.
- Configure the required security group and SSH access.

## Part 2 – Flask and Express on Separate EC2 Instances

- Provision a dedicated EC2 instance for the Flask backend.
- Provision a separate EC2 instance for the Express frontend.
- Create a VPC, public subnet, internet gateway and routing.
- Configure security groups for frontend, backend and SSH communication.
- Deploy applications using EC2 user data and Docker.

## Part 3 – Docker, ECR and ECS Deployment

- Build Docker images for Flask and Express.
- Push both images to separate Amazon ECR repositories.
- Create a VPC with two public subnets.
- Deploy separate Flask and Express services on Amazon ECS using Fargate.
- Configure AWS Cloud Map for backend service discovery.
- Configure an Application Load Balancer to expose the frontend.
- Verify application availability through the ALB.

## Repository Structure

```text
Terraform_PratheeshBabu/
├── Application/
│   ├── backend/
│   ├── frontend/
│   └── compose.yaml
├── Part-1/
│   ├── Terraform configuration files
│   └── terraform.tfvars.example
├── Part-2/
│   ├── Terraform configuration files
│   ├── frontend-app.tar.gz
│   └── terraform.tfvars.example
├── Part-3/
│   └── Terraform configuration files
├── Documentation/
└── README.md
