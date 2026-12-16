module "network" {
  source = "../../modules/network"

  name     = "shoplite-dev"
  vpc_cidr = "10.10.0.0/16"

  public_subnet_cidrs = [
    "10.10.1.0/24",
    "10.10.2.0/24"
  ]

  private_subnet_cidrs = [
    "10.10.11.0/24",
    "10.10.12.0/24"
  ]

  database_subnet_cidrs = [
    "10.10.21.0/24",
    "10.10.22.0/24"
  ]

  enable_nat_gateway = true
}

module "ecr" {
  source = "../../modules/ecr"

  name = "shoplite-dev"

  services = [
    "frontend",
    "catalog",
    "cart",
    "orders"
  ]

  force_delete = true
}

module "web" {
  source = "../../modules/web"

  name               = "shoplite-dev"
  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids

  instance_type    = "t3.micro"
  desired_capacity = 2

  frontend_repository_url = module.ecr.repository_urls["frontend"]
  frontend_repository_arn = module.ecr.repository_arns["frontend"]
  frontend_tag            = var.frontend_tag

  aws_region = "ap-south-1"

  depends_on = [
    module.network,
    module.ecr
  ]
}

module "database" {
  source = "../../modules/database"

  name                  = "shoplite-dev"
  vpc_id                = module.network.vpc_id
  database_subnet_ids   = module.network.database_subnet_ids
  app_security_group_id = module.web.app_security_group_id

  instance_class    = "db.t3.micro"
  engine_version    = "16"
  database_name     = "shoplite"
  master_username   = "shoplite"
  allocated_storage = 20
}
