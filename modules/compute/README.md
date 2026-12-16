# Terraform AWS Compute Module

Deploys reusable EC2 web instances with Nginx, configurable
HTTP security group rules and distribution across subnets.

## Usage

```hcl
module "compute" {
  source = "../../modules/compute"

  name           = "shoplite-dev"
  vpc_id         = module.network.vpc_id
  subnet_ids     = module.network.public_subnet_ids
  instance_type  = "t3.micro"
  instance_count = 1

  http_cidrs = ["0.0.0.0/0"]
}
```

## Requirements

| Requirement | Version |
|-------------|---------|
| Terraform | >= 1.10.0 |
| AWS Provider | ~> 6.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| name | Resource naming prefix | string | None | Yes |
| vpc_id | VPC ID for compute resources | string | None | Yes |
| subnet_ids | Subnets for EC2 placement | list(string) | None | Yes |
| instance_type | EC2 instance type | string | t3.micro | No |
| instance_count | Number of EC2 instances | number | 1 | No |
| http_cidrs | Allowed HTTP IPv4 CIDRs | list(string) | ["0.0.0.0/0"] | No |

## Outputs

| Name | Description |
|------|-------------|
| public_ips | Public IPv4 addresses of EC2 instances |
| security_group_id | ID of the web security group |

## Resources

- aws_security_group.web
- aws_vpc_security_group_ingress_rule.http
- aws_vpc_security_group_egress_rule.all
- aws_instance.web

## Data Sources

- aws_ami.amazon_linux

## Features

- Automatic Amazon Linux 2023 AMI discovery
- Dynamic HTTP ingress rules using for_each
- Configurable instance count
- Subnet distribution using element()
- Automatic Nginx installation through user data
- Public IPv4 addresses
- Encrypted gp3 root EBS volumes
- IMDSv2 enforcement
- Standard CPU credit mode
- Automatic root volume deletion on termination

## Security

- HTTP ingress is configurable through http_cidrs.
- SSH ingress is not enabled.
- All outbound IPv4 traffic is allowed.
- Instance metadata requires IMDSv2.
- Root EBS volumes are encrypted.

The default public HTTP rule is intended for this lab.
Production workloads should use appropriate access
restrictions and HTTPS.

## Design Notes

The module inherits its AWS provider configuration from
the calling root module.

The current AMI and CPU credit configuration are intended
for x86_64 burstable instance types such as t3.micro.

The subnet IDs must belong to the supplied VPC.

The instances require internet connectivity to download
Nginx packages during initialization.

The most recent matching AMI is selected dynamically.
A newer AMI may cause instance replacement in a later plan.

## Author

Syed Anshal Ali Shah

PSEB DevOps Bootcamp

Instructor: Haroon Khan
