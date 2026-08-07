# AWS Application Load Balancer (ALB) - Path Based Routing

## 📌 Project Overview

This project demonstrates how to configure an AWS Application Load Balancer (ALB) with Path-Based Routing using multiple EC2 instances running Nginx.

The ALB routes incoming requests to different backend EC2 instances based on the URL path.

---

## 🏗 Architecture

```
                 Internet
                     │
                     ▼
        Application Load Balancer
                     │
        ┌────────────┼────────────┐
        │            │            │
        ▼            ▼            ▼
       /         /images      /register
        │            │            │
        ▼            ▼            ▼
   EC2 Instance1 EC2 Instance2 EC2 Instance3
```

---

## 🚀 AWS Services Used

- Amazon VPC
- Internet Gateway
- Route Tables
- Public Subnets
- Security Groups
- Amazon EC2
- EC2 User Data
- Nginx
- Application Load Balancer
- Target Groups
- Listener Rules

---

## 📂 Project Workflow

1. Created a custom VPC.
2. Configured three public subnets in different Availability Zones.
3. Attached an Internet Gateway.
4. Configured Route Tables.
5. Created Security Groups.
6. Launched three EC2 instances.
7. Installed Nginx using EC2 User Data.
8. Created three Target Groups.
9. Registered EC2 instances.
10. Created an Application Load Balancer.
11. Configured Path-Based Routing.
12. Verified routing through the ALB.

---

## 🌐 Application URLs

| URL | Destination |
|------|-------------|
| / | Home Page |
| /images | Images Page |
| /register | Register Page |

---

## 📚 Learning Outcomes

- VPC Networking
- EC2 User Data
- Nginx Configuration
- Application Load Balancer
- Target Groups
- Listener Rules
- Path-Based Routing
- AWS Networking
- Troubleshooting

---

## 👨‍💻 Author

Abhishek C Y