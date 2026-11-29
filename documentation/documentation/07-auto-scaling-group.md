# 07 - Auto Scaling Group Configuration

## 1. Overview

An Amazon EC2 Auto Scaling Group (ASG) was created to manage application server instances automatically.

The Auto Scaling Group uses the EC2 Launch Template to launch and manage instances in the private application subnets.

## 2. Auto Scaling Group Configuration

| Setting | Value |
|---|---|
| Name | Project1-ASG |
| Minimum Capacity | 2 |
| Desired Capacity | 2 |
| Maximum Capacity | 4 |
| Launch Template | Project1 Launch Template |
| VPC | Project1-VPC |

## 3. Network Configuration

The Auto Scaling Group uses two private application subnets:

- Private-App-Subnet-1
- Private-App-Subnet-2

This distributes application instances across two Availability Zones.

## 4. Load Balancer Integration

The Auto Scaling Group is associated with the Target Group:

`Project1-TG`

This allows newly launched EC2 instances to be registered with the Target Group.

## 5. Instance Management

The Auto Scaling Group maintains the configured desired capacity of two instances.

It can launch additional instances when required, up to the configured maximum capacity of four.

## 6. High Availability

Deploying application instances across two Availability Zones helps improve application availability if one Availability Zone experiences a problem.

Note: The project uses one NAT Gateway, so outbound internet connectivity is not fully redundant.

## 7. Result

The Auto Scaling Group was created with a minimum capacity of two, desired capacity of two, and maximum capacity of four.

Final application health verification is still pending.

The next section covers deployment and application testing.
