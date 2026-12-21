variable "environment" {
  description = "ShopLite deployment environment"
  type        = string
  default     = "prod"
}

variable "release" {
  description = "ShopLite application release"
  type        = string
  default     = "1.1"
}


variable "ami_id" {
  description = "Pinned Amazon Linux 2023 AMI"
  type        = string
  default     = "ami-095ce49368f12e811"
}
