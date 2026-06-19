module "resource_group" {
    source              = "../../modules/azurerm_resource_group"
    rgs = var.rgs
    
}

module "virtual_network" {
    depends_on        = [module.resource_group]
    source              = "../../modules/azurerm_virtual_network"
    vnets = var.vnets
}

module "subnet" {
    depends_on        = [module.virtual_network]
    source              = "../../modules/azurerm_subnet"
    subnets = var.subnets
}

module "public_ip" {
    depends_on        = [module.resource_group]
    source              = "../../modules/azurerm_pip"
    pips = var.pips
}

module "network_security_group" {
    depends_on        = [module.resource_group]
    source              = "../../modules/azurerm_nsg"
    nsgs = var.nsgs
    nsg_rules = var.nsg_rules
}


module "nsg_subnet_assoc" {
    depends_on        = [module.subnet, module.network_security_group]
    source              = "../../modules/azurerm_nsg_subnet_assoc"
    nsg_subnet_assoc = var.nsg_subnet_assoc
}


module "bastion" {
    depends_on        = [module.resource_group, module.subnet, module.public_ip, module.network_security_group]
    source              = "../../modules/azurerm_bastion"
    bastions = var.bastions
}


module "nic" {
    depends_on        = [module.resource_group, module.subnet, module.network_security_group]
    source              = "../../modules/azurerm_nic"
    nics = var.nics
}


module "virtual_machine" {
    depends_on        = [module.resource_group, module.nic]
    source              = "../../modules/azurerm_compute"
    vms = var.vms
}

module "load_balancer" {
    depends_on        = [module.resource_group, module.public_ip, module.nic]
    source              = "../../modules/azurerm_lb"
    loadbalancers = var.loadbalancers
    nics = var.nics
}