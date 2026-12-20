variable "environment" {
  description = "ShopLite deployment environment"
  type        = string
  default     = "staging"
}

variable "release" {
  description = "ShopLite application release"
  type        = string
  default     = "1.1"
}


variable "ami_id" {
  description = "Pinned Amazon Linux 2023 AMI"
  type        = string
  default     = "ami-0960c2f9139091f16"
}
