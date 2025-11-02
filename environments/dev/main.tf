terraform {
  required_version = ">= 1.6.0"
}

module "network" {
  source   = "../../modules/network"
  env      = "dev"
  rg_name  = var.rg_name
  location = var.location
}

module "bastion" {
  source       = "../../modules/bastion"
  env          = "dev"
  rg_name      = var.rg_name
  location     = var.location
  subnet_id    = module.network.bastion_subnet_id
  public_ip_id = azurerm_public_ip.bastion_ip.id
}

module "jumphost" {
  source    = "../../modules/jumphost"
  env       = "dev"
  rg_name   = var.rg_name
  location  = var.location
  subnet_id = module.network.jumphost_subnet_id
  vm_size   = "Standard_B1ms"
}

module "paas_sql" {
  source             = "../../modules/paas/sql"
  env                = "dev"
  rg_name            = var.rg_name
  location           = var.location
  sql_admin_password = var.sql_admin_password
}

module "appgw" {
  source    = "../../modules/app_gateway"
  env       = "dev"
  rg_name   = var.rg_name
  location  = var.location
  subnet_id = module.network.appgw_subnet_id
}

module "apim" {
  source    = "../../modules/api_management"
  env       = "dev"
  rg_name   = var.rg_name
  location  = var.location
  subnet_id = module.network.appgw_subnet_id
}

module "aks" {
  source    = "../../modules/aks"
  env       = "dev"
  rg_name   = var.rg_name
  location  = var.location
  subnet_id = module.network.aks_subnet_id
}

module "private_endpoints" {
  source                = "../../modules/private_endpoints"
  env                   = "dev"
  rg_name               = var.rg_name
  location              = var.location
  subnet_id             = module.network.private_endpoint_subnet_id
  sql_resource_id       = module.paas_sql.sql_resource_id
  storage_resource_id   = var.storage_resource_id
}
