# AWS Infrastructure as Code - Static Website Deployment

## Project Overview

This project demonstrates the deployment of a containerized static website on AWS using Infrastructure as Code (IaC) principles.

The infrastructure was provisioned using AWS CloudFormation and includes a custom VPC, public and private subnets, internet connectivity, security groups, and an EC2 instance running Docker. The website is served through an Nginx container.

---

## Architecture

![AWS Static Website Architecture](./architecture-diagram.png)

```text
Internet → Internet Gateway → Public Route Table → Public Subnet → EC2 Instance → Docker → Nginx Container → Static Website
```

---

## Technologies Used

* AWS CloudFormation
* Amazon VPC
* Amazon EC2
* Security Groups
* Internet Gateway
* Route Tables
* Docker
* Nginx
* Git & GitHub
* Linux (Amazon Linux 2023)

---

## Infrastructure Components

### Networking Stack

The networking stack provisions:

* Custom VPC (10.0.0.0/16)
* Public Subnet (10.0.1.0/24)
* Private Subnet (10.0.2.0/24)
* Internet Gateway
* Route Table
* Public Route (0.0.0.0/0)

### Compute Stack

The compute stack provisions:

* EC2 Instance (t2.micro)
* Security Group
* SSH Access (Port 22)
* HTTP Access (Port 80)
* Application Access (Port 3000)

---

## Docker Configuration

The static website is containerized using Docker and served through Nginx.

### Dockerfile

```dockerfile
FROM nginx:latest

COPY index.html /usr/share/nginx/html/index.html
COPY error.html /usr/share/nginx/html/error.html
```

### Build Image

```bash
docker build -t static-website .
```

### Run Container

```bash
docker run -d \
  --restart unless-stopped \
  -p 80:80 \
  --name static-site \
  static-website
```

---

## Deployment Steps

### 1. Deploy Networking Infrastructure

Deploy the CloudFormation template:

```bash
aws cloudformation deploy \
  --stack-name vpc-stack \
  --template-file vpc-stack.yaml \
  --capabilities CAPABILITY_IAM
```

Resources created:

* VPC
* Public Subnet
* Private Subnet
* Internet Gateway
* Route Table
* Route Associations

### 2. Deploy Compute Infrastructure

Deploy:

```bash
aws cloudformation deploy \
  --stack-name ec2-stack \
  --template-file ec2-stack.yaml \
  --parameter-overrides \
    VpcId=<vpc-id-from-vpc-stack> \
    PublicSubnetId=<public-subnet-id-from-vpc-stack> \
    KeyName=<your-ec2-key-pair-name> \
  --capabilities CAPABILITY_IAM
```

Resources created:

* Security Group
* EC2 Instance
* Public IP Address

### 3. Configure EC2

Install Docker:

```bash
sudo dnf update -y
sudo dnf install docker -y
sudo systemctl start docker
sudo systemctl enable docker
```

### 4. Deploy Website Container

Clone repository:

```bash
git clone <repository-url>
```

Build image and run container.

### 5. Access Application

Open:

```text
http://<EC2-Public-IP>
```

---

## Screenshots

### VPC Stack - CloudFormation

![VPC Stack CloudFormation](screenshots/vpc_stack_cloudformation.png)

### EC2 Stack - CloudFormation

![EC2 Stack CloudFormation](screenshots/ec2_stack_cloudformation.png)

### EC2 Instance

![EC2 Instance](screenshots/ec2_instance.png)

### EC2 Login Terminal

![EC2 Login Terminal](screenshots/ec2_login_terminal.png)

---

## Learning Outcomes

Through this project I gained hands-on experience with:

* Infrastructure as Code using AWS CloudFormation
* AWS Networking (VPC, Subnets, Route Tables)
* EC2 provisioning and management
* Security Group configuration
* Docker containerization
* Nginx web server deployment
* Linux administration
* Git and GitHub workflows

---

## Future Enhancements

* Create a custom AMI
* Implement Launch Templates
* Configure Auto Scaling Groups
* Add Application Load Balancer
* Integrate Route 53
* Add CloudWatch Monitoring
* Implement CI/CD using Jenkins

---

## Author

Sufal Shirodkar

Software Developer | AWS Cloud Enthusiast | DevOps Learner
