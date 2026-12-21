# Reusable network module
module "network" {
  source       = "../../modules/network"

  name     = "shoplite-${var.environment}"
  vpc_cidr = "10.10.0.0/16"

  public_subnet_cidrs = [
    "10.10.1.0/24",
    "10.10.2.0/24"
  ]
}

# Reusable compute module
module "compute" {
  ami_id = var.ami_id
  source = "../../modules/compute"

  name           = "shoplite-${var.environment}"
  vpc_id         = module.network.vpc_id
  subnet_ids     = module.network.public_subnet_ids
  instance_type  = "t3.micro"
  instance_count = 1

  environment = var.environment
  release     = var.release

  http_cidrs = ["0.0.0.0/0"]

  depends_on = [module.network]
}
