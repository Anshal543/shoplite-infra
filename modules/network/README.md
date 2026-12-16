# Terraform AWS Network Module

Creates a reusable AWS VPC with public subnets, an internet
gateway, a public route table and subnet associations.

## Usage

```hcl
module "network" {
  source = "../../modules/network"

  name     = "shoplite-dev"
  vpc_cidr = "10.10.0.0/16"

  public_subnet_cidrs = [
    "10.10.1.0/24",
    "10.10.2.0/24"
  ]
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
| vpc_cidr | IPv4 CIDR block for the VPC | string | None | Yes |
| public_subnet_cidrs | Public subnet CIDR blocks | list(string) | None | Yes |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID of the created VPC |
| vpc_cidr | CIDR block of the VPC |
| public_subnet_ids | List of public subnet IDs |
| public_subnet_cidrs | List of public subnet CIDRs |
| availability_zones | Availability Zones used by the subnets |
| internet_gateway_id | ID of the internet gateway |
| public_route_table_id | ID of the public route table |

## Resources

- aws_vpc.main
- aws_subnet.public
- aws_internet_gateway.main
- aws_route_table.public
- aws_route.internet
- aws_route_table_association.public

## Features

- Dynamic Availability Zone discovery
- Configurable VPC CIDR
- Configurable number of public subnets
- DNS support and DNS hostnames enabled
- Automatic public IPv4 assignment
- Internet gateway connectivity
- Automatic route table associations
- Consistent resource naming
- No NAT gateway

## Design Notes

The module inherits its AWS provider configuration from
the calling root module.

Public subnets are distributed across available Availability
Zones using the Terraform count and element functions.

Subnet CIDRs must be non-overlapping and contained within
the supplied VPC CIDR.

This module is designed for public web infrastructure in
a learning environment. Private application and database
subnets are outside the scope of this lab.

## Author

Syed Anshal Ali Shah

PSEB DevOps Bootcamp

Instructor: Haroon Khan
