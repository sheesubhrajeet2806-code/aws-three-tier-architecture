## AWS Three-Tier Architecture Deployment

## Project Overview

This project demonstrates the design and deployment of a three-tier architecture on Amazon Web Services (AWS).

The architecture separates the application into three layers: Web Tier, Application Tier, and Database Tier. It uses AWS networking, compute, load balancing, auto scaling, and database services.

## AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Internet Gateway (IGW)
- NAT Gateway
- Route Tables
- Security Groups
- AWS IAM
- Amazon EC2
- Application Load Balancer (ALB)
- Auto Scaling Group (ASG)
- Amazon RDS (MySQL)

## Architecture

The project is organized into three layers:

1. **Web Tier:** Application Load Balancer distributes incoming HTTP traffic.
2. **Application Tier:** EC2 instances run in private subnets and are managed by an Auto Scaling Group.
3. **Database Tier:** Amazon RDS for MySQL is deployed in private database subnets.

## Repository Structure

```text
aws-three-tier-architecture/
├── architecture/
├── documentation/
├── scripts/
├── screenshots/
└── README.md
```

## Implementation Status

- [x] VPC and subnet creation
- [x] Internet Gateway and NAT Gateway setup
- [x] Route table configuration
- [x] Security groups and IAM role setup
- [x] RDS MySQL database creation
- [x] EC2 Launch Template creation
- [x] Application Load Balancer setup
- [x] Auto Scaling Group creation
- [ ] Application health verification
- [ ] End-to-end deployment testing

## Documentation

Detailed implementation steps and configuration notes will be maintained in the `documentation/` folder.

## Project Purpose

The objective of this project is to gain practical experience with AWS networking, high availability concepts, load balancing, auto scaling, and managed database services.

## Author

AWS Cloud Project – Three-Tier Architecture
