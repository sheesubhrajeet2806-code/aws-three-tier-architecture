# 09 - Troubleshooting and Debugging

## 1. Overview

This document records the troubleshooting process for the AWS Three-Tier Architecture project.

## 2. Issue: HTTP 502 Bad Gateway

### Problem

When accessing the application using the Application Load Balancer DNS name, the browser returned:

`502 Bad Gateway`

### Initial Checks

The following configurations were checked:

- ALB status: Active
- ALB listener: HTTP port 80
- Listener forwarding: Project1-TG
- Target Group protocol and port: HTTP 80
- EC2 security group: HTTP port 80 allowed from ALB-SG
- EC2 instance status checks: 2/2 passed for the checked instances

### Further Investigation

The Target Group later showed unhealthy EC2 targets.

The following checks are required:

1. Connect to an EC2 instance using AWS Systems Manager Session Manager.
2. Check the Apache service status.
3. Test the local webpage using curl.
4. Inspect the webpage files under `/var/www/html/`.
5. Review the Target Group health check settings.
6. Check Apache and system logs if required.

### Useful Linux Commands

Check Apache service:

```bash
sudo systemctl status httpd
```

Test the local webpage:

```bash
curl -I http://localhost/
```

Check website files:

```bash
ls -l /var/www/html/
```

Check Apache logs:

```bash
sudo tail -n 50 /var/log/httpd/error_log
```

## 3. Current Status

The HTTP 502 issue and Target Group health problem are still under investigation.

The exact root cause has not yet been confirmed.

## 4. Lessons Learned

- EC2 status checks do not guarantee that an application is healthy.
- Target Group health checks are important for load-balanced applications.
- Security Group rules must allow communication between the correct AWS resources.
- Apache must be running and serving the expected webpage.
- Troubleshooting should verify each layer independently.

## 5. Conclusion

This troubleshooting process helps identify application-level, networking, and health-check issues in an AWS deployment.
