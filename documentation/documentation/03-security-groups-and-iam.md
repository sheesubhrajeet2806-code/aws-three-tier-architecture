# 03 - Security Groups and IAM Configuration

## 1. Overview

Security Groups were configured to control inbound traffic between the Application Load Balancer, EC2 instances, and RDS database.

An IAM role was also created to allow EC2 instances to access AWS Systems Manager.

## 2. ALB Security Group

**Name:** ALB-SG

| Type | Protocol | Port | Source |
|---|---|---|---|
| HTTP | TCP | 80 | 0.0.0.0/0 |

Purpose: Allows incoming HTTP traffic from users to reach the Application Load Balancer.

## 3. EC2 Security Group

**Name:** EC2-SG

| Type | Protocol | Port | Source |
|---|---|---|---|
| HTTP | TCP | 80 | ALB-SG |

Purpose: Allows HTTP traffic to reach EC2 application instances only from the Application Load Balancer security group.

## 4. RDS Security Group

**Name:** RDS-SG

| Type | Protocol | Port | Source |
|---|---|---|---|
| MySQL/Aurora | TCP | 3306 | EC2-SG |

Purpose: Allows MySQL database connections from EC2 instances using the EC2 security group.

## 5. IAM Role Configuration

**IAM Role Name:** Project1-EC2-Role

| Setting | Value |
|---|---|
| Trusted Entity | EC2 |
| Attached Policy | AmazonSSMManagedInstanceCore |

Purpose: Allows EC2 instances to connect to AWS Systems Manager Session Manager without requiring direct SSH access.

## 6. Security Design

- The Application Load Balancer accepts public HTTP traffic.
- EC2 instances accept HTTP traffic only from the ALB security group.
- The RDS database accepts MySQL traffic only from the EC2 security group.
- EC2 instances use an IAM role for Systems Manager access.

## 7. Result

Security Groups and the EC2 IAM role were created and configured for the project.

The next section covers Amazon RDS MySQL database configuration.
