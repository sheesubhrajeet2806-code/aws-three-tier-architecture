# 08 - Deployment and Testing

## 1. Overview

This section describes the deployment process and verification steps for the AWS Three-Tier Architecture project.

## 2. Infrastructure Deployment

The following AWS resources were created:

- Custom VPC with CIDR `10.0.0.0/16`
- Six public and private subnets across two Availability Zones
- Internet Gateway and NAT Gateway
- Public, private application, and private database route tables
- Security Groups and IAM role
- Amazon RDS MySQL database
- EC2 Launch Template
- Application Load Balancer and Target Group
- EC2 Auto Scaling Group

## 3. EC2 Instance Verification

The EC2 instances were launched through the Auto Scaling Group.

Verification performed:

- EC2 instance status checks: 2/2 passed for the checked instances.
- Instance connectivity and web server health: Pending verification.

## 4. Target Group Verification

The Target Group was configured to monitor EC2 application instances using HTTP health checks.

Final target health verification: Pending.

## 5. Application Load Balancer Testing

The Application Load Balancer was configured with an HTTP listener on port `80`.

The ALB DNS name was used to test application access.

Initial browser testing returned an HTTP `502 Bad Gateway` response.

The issue is under investigation.

## 6. Database Connectivity

The RDS MySQL database was created successfully.

Application-to-database connectivity testing: Pending.

## 7. Overall Project Status

The AWS infrastructure resources have been created.

End-to-end application deployment is not yet verified. Target Group health and the HTTP 502 issue must be resolved before marking the project as successfully deployed.

## 8. Next Steps

- Verify Apache service on EC2 instances.
- Check the application webpage locally on EC2.
- Resolve Target Group health check failures.
- Retest the application through the ALB DNS name.
- Verify EC2-to-RDS connectivity.
