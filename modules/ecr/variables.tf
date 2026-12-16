variable "name" {
  description = "Repository name prefix"
  type        = string
}

variable "services" {
  description = "Application service names"
  type        = set(string)

  default = [
    "frontend",
    "catalog",
    "cart",
    "orders"
  ]
}

variable "force_delete" {
  description = "Allow repository deletion when images exist"
  type        = bool
  default     = false
}
