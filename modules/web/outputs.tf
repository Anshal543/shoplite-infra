output "alb_dns_name" {
  description = "Public ALB DNS name"
  value       = aws_lb.main.dns_name
}

output "alb_arn" {
  description = "Application Load Balancer ARN"
  value       = aws_lb.main.arn
}

output "target_group_arn" {
  description = "Application target group ARN"
  value       = aws_lb_target_group.app.arn
}

output "asg_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.app.name
}

output "app_security_group_id" {
  description = "Application security group ID"
  value       = aws_security_group.app.id
}

output "alb_security_group_id" {
  description = "ALB security group ID"
  value       = aws_security_group.alb.id
}

output "launch_template_id" {
  description = "EC2 launch template ID"
  value       = aws_launch_template.app.id
}

output "launch_template_version" {
  description = "Current launch template version"
  value       = aws_launch_template.app.latest_version
}

output "instance_role_name" {
  description = "Application EC2 IAM role"
  value       = aws_iam_role.app.name
}
