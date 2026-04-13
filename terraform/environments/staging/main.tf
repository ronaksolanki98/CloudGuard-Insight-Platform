locals {
  env = "staging"
}

resource "azurerm_resource_group" "rg" {
  name     = format("infra-%s-%s", var.name_prefix, local.env)
  location = var.location
  tags     = var.default_tags
}

module "network" {
  source              = "../modules/network"
  name_prefix         = format("%s-%s", var.name_prefix, local.env)
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.20.0.0/16"]
  subnets = [
    { name = "public", prefix = "10.20.1.0/24" },
    { name = "private", prefix = "10.20.2.0/24" }
  ]
  default_tags = var.default_tags
}

module "security" {
  source              = "../modules/security"
  name_prefix         = format("%s-%s", var.name_prefix, local.env)
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  ssh_cidr            = var.ssh_cidr
  monitoring_cidr     = "10.20.0.0/16"
  default_tags        = var.default_tags
}

module "storage" {
  source              = "../modules/storage"
  name_prefix         = format("%s-%s", var.name_prefix, local.env)
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  default_tags        = var.default_tags
}

module "compute" {
  source              = "../modules/compute"
  name_prefix         = format("%s-%s", var.name_prefix, local.env)
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  subnet_id           = module.network.subnet_ids["private"]
  admin_username      = var.admin_username
  admin_ssh_public_key = var.admin_ssh_public_key
  vm_size             = "Standard_B4ms"
  count               = 3
  default_tags        = var.default_tags
  network_security_group_id = module.security.nsg_id
}

module "monitoring" {
  source              = "../modules/monitoring"
  name_prefix         = format("%s-%s", var.name_prefix, local.env)
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  alert_webhook_url   = var.alert_webhook_url
  default_tags        = var.default_tags
}
