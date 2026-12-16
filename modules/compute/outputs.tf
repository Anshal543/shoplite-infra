output "public_ips" {
  description = "Public IPv4 addresses of the web instances"
  value       = aws_instance.web[*].public_ip
}

output "security_group_id" {
  description = "ID of the web security group"
  value       = aws_security_group.web.id
}
