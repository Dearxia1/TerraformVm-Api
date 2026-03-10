# Módulo para el Grupo de Recursos
module "resource_group" {
  source   = "./modules/resource_group"
  name     = var.name_function
  location = var.location
}

# Módulo para la Red
module "network" {
  source              = "./modules/network"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_name           = var.name_function
}

# Módulo para la Máquina Virtual
module "virtual_machine" {
  source              = "./modules/virtual_machine"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.network.subnet_id
  nsg_id              = module.network.nsg_id
  vm_name             = "${var.name_function}-vm"
  admin_username      = var.admin_username
  admin_password      = var.admin_password
}
