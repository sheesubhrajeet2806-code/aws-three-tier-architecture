# 04 - Amazon RDS MySQL Configuration

## 1. Overview

Amazon Relational Database Service (RDS) was used to create a managed MySQL database for the AWS Three-Tier Architecture project.

The database is deployed in private database subnets to avoid direct public internet access.

## 2. Database Configuration

| Setting | Value |
|---|---|
| AWS Service | Amazon RDS |
| Database Engine | MySQL |
| VPC | Project1-VPC |
| DB Subnet Group | Private DB Subnets |
| Public Access | No |
| Security Group | RDS-SG |
| Status | Available |

## 3. Database Networking

The RDS DB subnet group contains the following subnets:

- Private-DB-Subnet-1
- Private-DB-Subnet-2

The database uses the `RDS-SG` security group.

Inbound MySQL traffic is allowed on port `3306` from `EC2-SG`.

## 4. Security Configuration

- Public accessibility is disabled.
- The database is deployed within the custom VPC.
- Database access is restricted through the RDS security group.
- Database credentials and passwords must never be committed to GitHub.

## 5. Database Endpoint

AWS generated a database endpoint after the RDS instance was created.

The endpoint should be stored securely and must not be confused with a database password or other credentials.

## 6. Result

The RDS MySQL database was created successfully and its status was Available.

Application-to-database connectivity testing is still pending.

The next section covers the EC2 Launch Template configuration.
