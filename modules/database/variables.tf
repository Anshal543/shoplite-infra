variable "name" {
  description = "Database resource name prefix"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "database_subnet_ids" {
  description = "Isolated database subnet IDs"
  type        = list(string)
}

variable "app_security_group_id" {
  description = "Application security group allowed to access PostgreSQL"
  type        = string
}

variable "instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "engine_version" {
  description = "PostgreSQL engine version"
  type        = string
  default     = "16"
}

variable "database_name" {
  description = "Initial PostgreSQL database"
  type        = string
  default     = "shoplite"
}

variable "master_username" {
  description = "PostgreSQL master username"
  type        = string
  default     = "shoplite"
}

variable "allocated_storage" {
  description = "Allocated database storage in GiB"
  type        = number
  default     = 20
}
