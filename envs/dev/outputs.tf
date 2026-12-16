output "environment" {
  value = "dev"
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "vpc_cidr" {
  value = module.network.vpc_cidr
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "database_subnet_ids" {
  value = module.network.database_subnet_ids
}

output "availability_zones" {
  value = module.network.availability_zones
}

output "nat_gateway_id" {
  value = module.network.nat_gateway_id
}

output "repository_urls" {
  value = module.ecr.repository_urls
}

output "url" {
  description = "ShopLite storefront URL"
  value       = "http://${module.web.alb_dns_name}"
}

output "alb_arn" {
  value = module.web.alb_arn
}

output "target_group_arn" {
  value = module.web.target_group_arn
}

output "asg_name" {
  value = module.web.asg_name
}

output "app_security_group_id" {
  value = module.web.app_security_group_id
}

output "alb_security_group_id" {
  value = module.web.alb_security_group_id
}

output "launch_template_id" {
  value = module.web.launch_template_id
}

output "launch_template_version" {
  value = module.web.launch_template_version
}

output "instance_role_name" {
  value = module.web.instance_role_name
}

output "db_endpoint" {
  description = "PostgreSQL database hostname"
  value       = module.database.endpoint
}

output "db_secret_arn" {
  description = "RDS-managed master credentials secret ARN"
  value       = module.database.master_secret_arn
}

output "db_identifier" {
  value = module.database.identifier
}

output "db_port" {
  value = module.database.port
}

output "db_security_group_id" {
  value = module.database.security_group_id
}

output "db_name" {
  value = module.database.database_name
}
