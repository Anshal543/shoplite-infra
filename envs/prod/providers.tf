provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "ShopLite"
      Environment = "prod"
      Owner       = "Anshal"
      ManagedBy   = "Terraform"
      Lab         = "IaC-Lab-5"
    }
  }
}
