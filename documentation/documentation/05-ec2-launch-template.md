# 05 - EC2 Launch Template Configuration

## 1. Overview

An EC2 Launch Template was created to define the configuration used when launching application server instances.

The Auto Scaling Group uses this Launch Template to launch EC2 instances in the private application subnets.

## 2. Launch Template Configuration

| Setting | Value |
|---|---|
| Operating System | Amazon Linux 2023 |
| Instance Security Group | EC2-SG |
| IAM Instance Profile | Project1-EC2-Role |
| Web Server | Apache HTTP Server |
| User Data | Application installation and configuration script |

## 3. User Data Configuration

A User Data script was configured to automate the initial setup of the EC2 application servers.

The script performs the following tasks:

1. Updates installed packages.
2. Installs Apache HTTP Server.
3. Enables the Apache service.
4. Starts the Apache service.
5. Creates a sample HTML webpage.

## 4. Network Configuration

EC2 instances are launched in the following private application subnets:

- Private-App-Subnet-1
- Private-App-Subnet-2

The EC2 security group allows HTTP traffic on port `80` only from `ALB-SG`.

## 5. IAM Configuration

The Launch Template uses the `Project1-EC2-Role` IAM instance profile.

The attached `AmazonSSMManagedInstanceCore` policy supports Systems Manager Session Manager access.

## 6. Result

The EC2 Launch Template was created and configured for use by the Auto Scaling Group.

Application health verification is still pending.

The next section covers the Application Load Balancer and Target Group.
