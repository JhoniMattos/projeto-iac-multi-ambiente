module "network" {
  source        = "./modules/network"
  vpc_cidr      = var.vpc_cidr
  environment   = var.environment
  public_cidrs  = var.public_cidrs
  private_cidrs = var.private_cidrs
  aws_region    = var.aws_region
}

module "compute" {
  source                     = "./modules/compute"
  environment                = var.environment
  instance_type              = var.instance_type
  key_name                   = var.key_name
  subnet_ids                 = module.network.private_subnet_ids
  network_private_subnet_ids = module.network.private_subnet_ids
  vpc_id                     = module.network.vpc_id
  depends_on                 = [module.network]
}
