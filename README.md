# AWS Multi-AZ VPC Infrastructure with Terraform

## 📌 Project Overview

This project provisions a production-style AWS network architecture using Terraform.  
It demonstrates infrastructure design best practices including multi-AZ deployment, network segmentation, secure access patterns, and remote state management.

The infrastructure includes:

- Custom VPC
- 2 Public Subnets (Multi-AZ)
- 2 Private Subnets (Multi-AZ)
- Internet Gateway
- NAT Gateway
- Public & Private Route Tables
- Bastion Host (Public Subnet)
- Private Application Server (No Public IP)
- Security Groups (Least Privilege)
- Remote Terraform Backend (S3 + DynamoDB)

---

## 🏗 Architecture Design

### VPC CIDR

### Subnet Layout

| Subnet Type | Availability Zone | CIDR          |
| ----------- | ----------------- | ------------- |
| Public A    | us-east-1a        | 10.0.1.0/24   |
| Public B    | us-east-1b        | 10.0.2.0/24   |
| Private A   | us-east-1a        | 10.0.101.0/24 |
| Private B   | us-east-1b        | 10.0.102.0/24 |

### Routing Strategy

- Public Subnets → `0.0.0.0/0` → Internet Gateway
- Private Subnets → `0.0.0.0/0` → NAT Gateway
- Internal communication → local route

---

## 🔐 Security Design

- Bastion host deployed in public subnet
- Application server deployed in private subnet (no public IP)
- SSH access restricted via Security Groups
- No hardcoded credentials
- Remote Terraform state encryption enabled

---

## 🗂 Project Structure

---

## 🗄 Remote Backend Configuration

Terraform state is stored remotely using:

- **S3 bucket** for state storage
- **DynamoDB table** for state locking
- State encryption enabled

This ensures:

- State consistency
- Team collaboration safety
- Protection against concurrent applies
- Production-ready workflow

---

## 🚀 Deployment Instructions

### 1️⃣ Clone Repository

```bash
git clone https://github.com/therealmahmoud/aws-terraform-multi-az-vpc.git
cd aws-terraform-multi-az-vpc
```

2️⃣ Initialize Terraform
terraform init

3️⃣ Validate Configuration
terraform validate

4️⃣ Review Execution Plan
terraform plan

5️⃣ Apply Infrastructure
terraform apply
