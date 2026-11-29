# 01 - VPC and Subnets Configuration

## 1. Project Overview

The first step of the AWS Three-Tier Architecture project was creating a custom Amazon Virtual Private Cloud (VPC).

The VPC provides an isolated network environment for deploying AWS resources.

## 2. VPC Configuration

| Setting | Value |
|---|---|
| VPC Name | Project1-VPC |
| IPv4 CIDR | 10.0.0.0/16 |
| AWS Region | Asia Pacific (Mumbai) |
| Region Code | ap-south-1 |

## 3. Subnet Configuration

Six subnets were created across two Availability Zones.

### Public Subnets

| Subnet Name | CIDR |
|---|---|
| Public-Subnet-1 | 10.0.1.0/24 |
| Public-Subnet-2 | 10.0.2.0/24 |

These subnets are designed to host internet-facing resources such as the Application Load Balancer.

### Private Application Subnets

| Subnet Name | CIDR |
|---|---|
| Private-App-Subnet-1 | 10.0.11.0/24 |
| Private-App-Subnet-2 | 10.0.12.0/24 |

These subnets are used for application EC2 instances managed by the Auto Scaling Group.

### Private Database Subnets

| Subnet Name | CIDR |
|---|---|
| Private-DB-Subnet-1 | 10.0.21.0/24 |
| Private-DB-Subnet-2 | 10.0.22.0/24 |

These subnets are reserved for database resources such as Amazon RDS.

## 4. Internet Gateway

An Internet Gateway named `Project1-IGW` was created and attached to `Project1-VPC`.

It provides internet connectivity to resources in the public subnets through the appropriate route table.

## 5. NAT Gateway

A NAT Gateway named `Project1-NAT-GW` was created in a public subnet.

It allows resources in the private application subnets to initiate outbound internet connections without being directly accessible from the internet.

## 6. Result

The VPC and six-subnet network structure were created successfully.

The next documentation section covers route tables and network routing.
