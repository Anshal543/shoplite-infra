# IaC Lab 7 - Promote Dev to Staging to Prod

## Student Information

- Student: Syed Anshal Ali Shah
- Instructor: Haroon Khan
- Program: PSEB DevOps Bootcamp
- AWS Region: ap-south-1
- Git Branch: part8

## Architecture

| Environment | VPC CIDR | EC2 Count | Release |
|-------------|----------|-----------|---------|
| dev | 10.10.0.0/16 | 1 | 1.1 |
| staging | 10.30.0.0/16 | 1 | 1.1 |
| prod | 10.20.0.0/16 | 2 | 1.1 |

## Features

- Reusable Terraform network and compute modules
- Directory-per-environment architecture
- Shared S3 backend configuration
- Independent remote state keys
- S3 native state locking
- Amazon Linux 2023
- Nginx deployment using cloud-init
- Parameterized environment and release variables
- Immutable EC2 replacements
- Create-before-destroy lifecycle rules
- Unique security group name prefixes
- Explicit AMI pinning
- IMDSv2 enforcement
- Encrypted gp3 EBS volumes

## Backend Initialization

Create envs/backend.hcl from envs/backend.hcl.example
and configure your existing S3 state bucket.

From each environment directory, initialize using
its corresponding state key.

Example for development:

terraform init \
  -backend-config=../backend.hcl \
  -backend-config="key=envs/dev/terraform.tfstate" \
  -reconfigure

## Deployment Results

Release 1.0 was successfully deployed across all three
environments using 37 Terraform-managed resources.

Release 1.1 was promoted in the following order:

1. Development
2. Staging
3. Production

All four EC2 instances were successfully replaced during
the release promotion process.

All websites returned HTTP 200 with the correct
environment and release information.

## Troubleshooting

The dynamic AMI lookup returned different AMI IDs,
causing unexpected EC2 replacement plans.

This was resolved by explicitly pinning each environment
to its deployed AMI.

After correction, Terraform plans became deterministic
and release changes triggered replacement through user_data.

## Stale Plan Protection

Original state serial: 20
Updated state serial: 21

Terraform rejected the outdated saved plan with:

Error: Saved plan is stale

Exit code: 1

The temporary demonstration tag was removed successfully.

## Availability Considerations

Create-before-destroy creates replacement infrastructure
before removing the original infrastructure.

It does not guarantee zero application downtime because
EC2 creation does not guarantee application readiness.

A load balancer with health checks and controlled traffic
switching would provide a more reliable deployment strategy.

## Production Review

The production saved plan was reviewed before application.
The recorded reviewer was Anshal; independent peer review
has not been confirmed.

## Cleanup

All three environments are intended to be destroyed after
successful verification.

The shared S3 backend and default VPC are retained.
