# Reusable network module
module "network" {
  source = "../../modules/network"

  name     = "shoplite-dev"
  vpc_cidr = "10.10.0.0/16"

  public_subnet_cidrs = [
    "10.10.1.0/24",
    "10.10.2.0/24"
  ]
}

# Reusable compute module
module "compute" {
  source = "../../modules/compute"

  name           = "shoplite-dev"
  vpc_id         = module.network.vpc_id
  subnet_ids     = module.network.public_subnet_ids
  instance_type  = "t3.micro"
  instance_count = 1

  http_cidrs = ["0.0.0.0/0"]

  depends_on = [module.network]
}
