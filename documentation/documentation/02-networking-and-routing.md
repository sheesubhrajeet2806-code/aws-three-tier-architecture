# 02 - Networking and Routing Configuration

## 1. Overview

This section explains the network routing configuration used in the AWS Three-Tier Architecture project.

Three route tables were created to control traffic between public, application, and database subnets.

## 2. Internet Gateway

| Setting | Value |
|---|---|
| Name | Project1-IGW |
| Attached VPC | Project1-VPC |

The Internet Gateway provides internet connectivity to resources in the public subnets.

## 3. NAT Gateway

| Setting | Value |
|---|---|
| Name | Project1-NAT-GW |
| VPC | Project1-VPC |
| Location | Public subnet |
| Elastic IP | Allocated |
| Status | Available |

The NAT Gateway allows private application instances to access the internet for outbound connections and software updates.

Note: This project uses one NAT Gateway to reduce lab costs. It is not a fully redundant production configuration.

## 4. Public Route Table

| Destination | Target |
|---|---|
| 10.0.0.0/16 | Local |
| 0.0.0.0/0 | Internet Gateway |

Associated subnets:

- Public-Subnet-1
- Public-Subnet-2

## 5. Private Application Route Table

| Destination | Target |
|---|---|
| 10.0.0.0/16 | Local |
| 0.0.0.0/0 | NAT Gateway |

Associated subnets:

- Private-App-Subnet-1
- Private-App-Subnet-2

## 6. Private Database Route Table

| Destination | Target |
|---|---|
| 10.0.0.0/16 | Local |

Associated subnets:

- Private-DB-Subnet-1
- Private-DB-Subnet-2

The database subnets do not have a direct internet route.

## 7. Result

The three route tables were configured to separate public, application, and database network traffic.

The next section covers Security Groups and IAM configuration.
