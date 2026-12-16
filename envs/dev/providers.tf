provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "ShopLite"
      Environment = "dev"
      Owner       = "Anshal"
      ManagedBy   = "Terraform"
      Lab         = "IaC-Lab-6"
    }
  }
}
