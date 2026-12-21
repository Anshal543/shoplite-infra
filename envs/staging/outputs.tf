output "vpc_id" {
  description = "Development VPC ID"
  value       = module.network.vpc_id
}

output "vpc_cidr" {
  description = "Development VPC CIDR"
  value       = module.network.vpc_cidr
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "public_subnet_cidrs" {
  description = "Public subnet CIDR blocks"
  value       = module.network.public_subnet_cidrs
}

output "availability_zones" {
  description = "Availability Zones used by the network"
  value       = module.network.availability_zones
}

output "internet_gateway_id" {
  description = "Internet gateway ID"
  value       = module.network.internet_gateway_id
}

output "public_route_table_id" {
  description = "Public route table ID"
  value       = module.network.public_route_table_id
}

output "security_group_id" {
  description = "Web security group ID"
  value       = module.compute.security_group_id
}

output "public_ips" {
  description = "Public IPv4 addresses of web instances"
  value       = module.compute.public_ips
}

output "website_urls" {
  description = "HTTP URLs of the Nginx websites"
  value = [
    for ip in module.compute.public_ips :
    "http://${ip}"
  ]
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}

output "release" {
  description = "Application release"
  value       = var.release
}
