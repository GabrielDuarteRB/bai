module "network" {
  source = "./modules/network"
}

module "compute" {
  source     = "./modules/compute"
  subnet_id  = module.network.subnet_id
  sg_id      = module.network.sg_id
  public_key = var.public_key
}

module "database" {
  source      = "./modules/database"
  sg_id       = module.network.sg_id
  db_password = var.db_password
  subnet_ids  = [module.network.subnet_id, module.network.subnet_b_id]
}
