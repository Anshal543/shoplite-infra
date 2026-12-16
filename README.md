# ShopLite Infrastructure

## IaC Lab 5 - Build Reusable Network and Compute Modules

- Student: Syed Anshal Ali Shah
- Instructor: Haroon Khan
- Program: PSEB DevOps Bootcamp
- AWS Region: ap-south-1
- Infrastructure as Code: Terraform

## Project Overview

This project demonstrates reusable Terraform modules for
deploying AWS networking and EC2 compute infrastructure
across isolated development and production environments.

## Modules

- Network: VPC, public subnets, internet gateway and routing.
- Compute: EC2 instances, security groups and Nginx.

## Environments

| Environment | VPC CIDR | Instances | Deployment |
|-------------|----------|-----------|------------|
| Development | 10.10.0.0/16 | 1 | Apply |
| Production | 10.20.0.0/16 | 2 | Plan only |

## Remote State

Each environment uses a separate S3 backend state key.

- Dev: envs/dev/terraform.tfstate
- Prod: envs/prod/terraform.tfstate

## Security and Cost Controls

- Encrypted remote state
- S3 public access blocked
- S3 state versioning
- Native S3 state locking
- No NAT gateways
- Production plan only
- Development infrastructure destroyed after validation

## Implementation Results

- Reusable network and compute modules created.
- Development infrastructure successfully deployed.
- 12 Terraform-managed development resources created.
- Nginx website verified with HTTP 200.
- Production plan generated with 13 resources.
- Production infrastructure was not deployed.
- Development and production use independent remote state.
- Shared compute module updated with indexed EC2 Name tags.
- Development tag update applied in-place.

## Module Versioning

Git tags can be used to pin Terraform module versions.

For example:

```hcl
source = "git::https://github.com/Anshal543/shoplite-infra.git//modules/compute?ref=v0.1.0"
```

Development can test a newer module version while production
continues using a previously validated version.

## Verification Notes

Website connectivity and Terraform deployment were verified.

Additional infrastructure acceptance tests, AWS Console
verification and selected post-update checks were skipped.

## Release

Version: v0.1.0
