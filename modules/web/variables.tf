variable "name" {
  description = "Web infrastructure name prefix"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets for the ALB"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnets for EC2 instances"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "desired_capacity" {
  description = "Desired number of application instances"
  type        = number
  default     = 2
}

variable "frontend_repository_url" {
  description = "Frontend ECR repository URL"
  type        = string
}

variable "frontend_repository_arn" {
  description = "Frontend ECR repository ARN"
  type        = string
}

variable "frontend_tag" {
  description = "Immutable Docker image tag"
  type        = string
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}
