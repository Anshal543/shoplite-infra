variable "github_repo" {
  description = "GitHub repository in owner/repository format"
  type        = string
}

variable "state_bucket" {
  description = "Existing S3 Terraform state bucket"
  type        = string
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "github_oidc_subject_prefix" {
  description = "GitHub OIDC repository identity including immutable IDs"
  type        = string
}
