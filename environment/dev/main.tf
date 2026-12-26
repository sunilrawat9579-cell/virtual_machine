module "resource_group" {
  source = "../../moduls/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]
  source     = "../../moduls/azurerm_virtual_network"
  vnets      = var.vnets
}

module "subnet" {
  depends_on = [module.virtual_network]
  source     = "../../moduls/azurerm_subnet"
  snets      = var.snets
}


module "public_ip" {
  depends_on = [module.resource_group]
  source     = "../../moduls/azurerm_public_ip"
  pips       = var.pips
}


module "kv" {
  depends_on = [module.resource_group]
  source     = "../../moduls/azurerm_key_vault"
  kvs        = var.kvs
}

module "vm" {
  depends_on = [module.resource_group, module.virtual_network]
  source     = "../../moduls/azurerm_virtual_machine"
  vms        = var.vms
}
