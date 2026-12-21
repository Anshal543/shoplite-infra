output "role_arn" {
  description = "IAM role ARN used by GitHub Actions"
  value       = aws_iam_role.terraform_ci.arn
}

output "role_name" {
  description = "Terraform CI IAM role name"
  value       = aws_iam_role.terraform_ci.name
}

output "oidc_provider_arn" {
  description = "GitHub Actions OIDC provider ARN"
  value       = aws_iam_openid_connect_provider.github.arn
}

output "github_repository" {
  description = "GitHub repository trusted by the IAM role"
  value       = var.github_repo
}
