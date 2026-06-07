module "dev" {
  source = "./modules/infra"

  env           = "dev"
  instance_type = "t3.micro"
}

module "prod" {
  source = "./modules/infra"

  env           = "prod"
  instance_type = "t3.micro"
}
