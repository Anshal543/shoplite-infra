# IaC Lab 6 - ShopLite End-to-End Infrastructure

## Student Information

- Student: Syed Anshal Ali Shah
- Program: PSEB DevOps Bootcamp
- Instructor: Haroon Khan
- AWS Region: ap-south-1
- Git Branch: part7

## Objective

Deploy a complete ShopLite infrastructure using reusable
Terraform modules, Docker, Amazon ECR, Application Load
Balancer, Auto Scaling, RDS and Secrets Manager.

## Architecture

- Custom VPC: 10.10.0.0/16
- Two public subnets
- Two private application subnets
- Two isolated database subnets
- Internet Gateway
- Single NAT Gateway with Elastic IP
- Four immutable ECR repositories
- Internet-facing Application Load Balancer
- Auto Scaling Group with two private EC2 instances
- Amazon Linux 2023
- Docker and Nginx storefront
- IAM instance profile
- AWS Systems Manager Session Manager
- Private RDS PostgreSQL 16.13
- AWS Secrets Manager managed credentials

## Security Controls

- No public IP addresses on application instances
- No SSH access or key pairs
- IMDSv2 required
- Encrypted EC2 storage
- Encrypted RDS storage
- Database access restricted to application security group
- Isolated database route tables
- TLS 1.3 PostgreSQL connection
- Immutable ECR image tags
- ECR image scanning on push
- Restricted ECR pull permissions
- Automatic database password rotation every seven days
- Actual database password absent from Terraform state

## Immutable Release

The original frontend image was version 1.0.0.

Version 1.0.1 introduced a new page heading, background
color and visible release marker.

Terraform updated the launch template and Auto Scaling
Group without recreating the VPC, ALB or database.

Both original EC2 instances were replaced successfully.

## Release Verification Results

| Metric | Result |
|---|---|
| Launch template version | 2 |
| Instance refresh | Successful |
| Refresh completion | 100% |
| Instances replaced | 2 of 2 |
| Total HTTP requests | 313 |
| Successful HTTP requests | 312 |
| Failed requests | 1 |
| Observed availability | 99.68% |
| Version 1.0.0 responses | 131 |
| Version 1.0.1 responses | 181 |
| Mean response time | 306.3 ms |
| Final frontend version | 1.0.1 |
| Terraform drift | None |

One request returned HTTP 000 after approximately eight
seconds. The exact cause was not established. Therefore,
100% availability and zero downtime cannot be claimed.

## Database Verification

- PostgreSQL version: 16.13
- Database: shoplite
- Database username: shoplite
- Database port: 5432
- TLS version: TLS 1.3
- CRUD operations verified
- Two product records remaining after CRUD testing

## Implementation Notes

The original Docker storefront was unavailable, so a
replacement HTML and Nginx storefront was created.

The Terraform modules were implemented using the
assignment requirements because referenced module source
sections were not included in the provided assignment.

## Production Improvements

- HTTPS using ACM certificates
- NAT Gateway per Availability Zone
- Multi-AZ RDS deployment
- RDS deletion protection
- Final snapshots and longer backup retention
- AWS WAF integration
- Centralized logging and monitoring
- CloudWatch alarms and deployment health monitoring
- Automated CI/CD pipelines
- Full database TLS certificate verification
- Application-specific database credentials

## Cleanup

All Lab 6 infrastructure is intended to be destroyed
using Terraform after verification.

The existing shared Terraform backend, default VPC and
MFA configuration are preserved.
