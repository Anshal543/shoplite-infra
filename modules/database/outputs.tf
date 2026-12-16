output "endpoint" {
  description = "PostgreSQL database hostname"
  value       = aws_db_instance.main.address
}

output "port" {
  description = "PostgreSQL database port"
  value       = aws_db_instance.main.port
}

output "identifier" {
  description = "RDS database identifier"
  value       = aws_db_instance.main.identifier
}

output "master_secret_arn" {
  description = "ARN of the RDS-managed Secrets Manager secret"
  value       = aws_db_instance.main.master_user_secret[0].secret_arn
}

output "security_group_id" {
  description = "Database security group ID"
  value       = aws_security_group.database.id
}

output "database_name" {
  description = "PostgreSQL database name"
  value       = aws_db_instance.main.db_name
}
