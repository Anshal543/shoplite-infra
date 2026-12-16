variable "name" {
  description = "Name prefix for compute resources"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC for compute resources"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs for EC2 placement"
  type        = list(string)

  validation {
    condition     = length(var.subnet_ids) > 0
    error_message = "At least one subnet ID is required."
  }
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default     = 1

  validation {
    condition = (
      var.instance_count >= 1 &&
      floor(var.instance_count) == var.instance_count
    )
    error_message = "Instance count must be a positive integer."
  }
}

variable "http_cidrs" {
  description = "IPv4 CIDR blocks allowed to access HTTP"
  type        = list(string)
  default     = ["0.0.0.0/0"]

  validation {
    condition = alltrue([
      for cidr in var.http_cidrs :
      can(cidrnetmask(cidr))
    ])
    error_message = "HTTP CIDRs must be valid IPv4 CIDR blocks."
  }
}
