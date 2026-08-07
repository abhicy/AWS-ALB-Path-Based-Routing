# 🚀 AWS ALB Path-Based Routing using EC2, Target Groups & Nginx

## 📌 Project Overview

This project demonstrates how to configure an **AWS Application Load Balancer (ALB)** to route incoming HTTP requests to different EC2 instances based on the URL path.

The project was implemented using **Amazon EC2, Application Load Balancer (ALB), Target Groups, VPC, Internet Gateway, Route Tables, Security Groups, and Nginx**.

---

# 🏗 Architecture

```
                    Internet
                        │
                        ▼
          Application Load Balancer
                    (HTTP : 80)
                        │
      ┌─────────────────┼─────────────────┐
      │                 │                 │
      ▼                 ▼                 ▼
      /              /images          /register
      │                 │                 │
      ▼                 ▼                 ▼
Home Target Group   Images Target Group  Register Target Group
      │                 │                 │
      ▼                 ▼                 ▼
 EC2 Instance 1     EC2 Instance 2     EC2 Instance 3
 Home Page          Images Page        Register Page
```

---

# ⚙️ AWS Services Used

- Amazon VPC
- Public Subnets
- Internet Gateway
- Route Table
- Security Groups
- Amazon EC2
- Target Groups
- Application Load Balancer (ALB)
- Nginx
- EC2 User Data

---

# 📂 Repository Structure

```
AWS-ALB-Path-Based-Routing/
│
├── README.md
├── architecture/
│     └── architecture.md
│
├── userdata/
│     ├── home-userdata.sh
│     ├── images-userdata.sh
│     └── register-userdata.sh
│
├── screenshots/
│     ├── 01-vpc-created.jpeg
│     ├── 02-internet-gateway-attached.jpeg
│     ├── 03-public-subnets.jpeg
│     ├── 04-route-table.jpeg
│     ├── 05-security-group.jpeg
│     ├── 06-application-load-balancer.jpeg
│     ├── 07-target-groups.jpeg
│     ├── 08-home-page.jpeg
│     ├── 09-images-page.jpeg
│     └── 10-register-page.jpeg
│
└── docs/
```

---

# 📖 Project Workflow

## Step 1

Created a custom VPC.

---

## Step 2

Created three Public Subnets across different Availability Zones.

---

## Step 3

Created and attached an Internet Gateway.

---

## Step 4

Configured Route Tables and associated them with the Public Subnets.

---

## Step 5

Created a Security Group allowing:

- HTTP (80)
- SSH (22)

---

## Step 6

Launched three Ubuntu EC2 instances.

Each instance was configured automatically using **EC2 User Data**.

| EC2 Instance | Purpose |
|--------------|----------|
| EC2-1 | Home Page |
| EC2-2 | Images Page |
| EC2-3 | Register Page |

---

## Step 7

Installed Nginx automatically using User Data.

Each instance serves different content.

---

## Step 8

Created three Target Groups.

- Home Target Group
- Images Target Group
- Register Target Group

---

## Step 9

Registered EC2 instances with their respective Target Groups.

---

## Step 10

Created an Internet-facing Application Load Balancer.

---

## Step 11

Configured Listener Rules.

| Path | Target Group |
|-------|--------------|
| / | Home |
| /images | Images |
| /register | Register |

---

## Step 12

Verified Path-Based Routing using the ALB DNS Name.

---

# 📸 Project Screenshots

## VPC Created

![](screenshots/01-vpc-created.jpeg)

---

## Internet Gateway

![](screenshots/02-internet-gateway-attached.jpeg)

---

## Public Subnets

![](screenshots/03-public-subnets.jpeg)

---

## Route Table

![](screenshots/04-route-table.jpeg)

---

## Security Group

![](screenshots/05-security-group.jpeg)

---

## Application Load Balancer

![](screenshots/06-application-load-balancer.jpeg)

---

## Target Groups

![](screenshots/07-target-groups.jpeg)

---

## Home Page

![](screenshots/08-home-page.jpeg)

---

## Images Page

![](screenshots/09-images-page.jpeg)

---

## Register Page

![](screenshots/10-register-page.jpeg)

---

# 🧪 Testing

Verified the following URLs through the ALB DNS.

| URL | Result |
|------|--------|
| `/` | Home Page |
| `/images` | Images Page |
| `/register` | Register Page |

---

# 🎯 Learning Outcomes

Through this project I learned:

- AWS VPC Networking
- Public Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Amazon EC2
- EC2 User Data
- Nginx Installation
- Target Groups
- Application Load Balancer
- Path-Based Routing
- Listener Rules
- High Availability Architecture

---

# 👨‍💻 Author

**Abhishek C Y**

DevOps Engineer | AWS | Docker | Kubernetes | Jenkins | Terraform | Linux | Git

GitHub:
https://github.com/abhicy

LinkedIn:
www.linkedin.com/in/abhishekyaragambalimath


---
⭐ If you found this project helpful, consider giving it a Star!
