# 06 - Application Load Balancer and Target Group

## 1. Overview

An Application Load Balancer (ALB) was created to distribute incoming HTTP traffic across EC2 application instances.

A Target Group was configured to register the EC2 instances and perform health checks.

## 2. Application Load Balancer Configuration

| Setting | Value |
|---|---|
| Name | Project1-ALB |
| Scheme | Internet-facing |
| Listener | HTTP |
| Listener Port | 80 |
| Security Group | ALB-SG |
| VPC | Project1-VPC |

## 3. Network Configuration

The Application Load Balancer is deployed across the two public subnets:

- Public-Subnet-1
- Public-Subnet-2

This allows users to access the application through the ALB DNS name.

## 4. Target Group Configuration

| Setting | Value |
|---|---|
| Name | Project1-TG |
| Target Type | Instances |
| Protocol | HTTP |
| Port | 80 |
| VPC | Project1-VPC |
| Health Check Protocol | HTTP |
| Health Check Path | Configured HTTP path |

## 5. Traffic Flow

1. Users send HTTP requests to the Application Load Balancer.
2. The ALB forwards requests to the Target Group.
3. The Target Group routes traffic to registered EC2 instances.
4. Health checks monitor the availability of application instances.

## 6. Security

- ALB-SG allows public HTTP traffic on port 80.
- EC2-SG allows HTTP traffic only from ALB-SG.
- EC2 instances are deployed in private application subnets.

## 7. Result

The Application Load Balancer and Target Group were created.

The end-to-end application test and Target Group health verification are still pending.

The next section covers the Auto Scaling Group configuration.
