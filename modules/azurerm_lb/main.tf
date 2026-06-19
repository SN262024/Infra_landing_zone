data "azurerm_public_ip" "pip" {
  for_each = var.loadbalancers

  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
}

data "azurerm_network_interface" "nic" {
  for_each = var.nics

  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}

resource "azurerm_lb" "lb" {
  for_each = var.loadbalancers

  name                = each.value.lb_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  sku                 = each.value.sku

  frontend_ip_configuration {
    name = each.value.frontend_ip_configuration.name

    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "backend" {
  for_each = var.loadbalancers

  name            = each.value.backend_pool.name
  loadbalancer_id = azurerm_lb.lb[each.key].id
}

resource "azurerm_lb_probe" "probe" {
  for_each = var.loadbalancers

  name            = each.value.probe.name
  loadbalancer_id = azurerm_lb.lb[each.key].id

  protocol = each.value.probe.protocol
  port     = each.value.probe.port
}

resource "azurerm_lb_rule" "rule" {
  for_each = var.loadbalancers

  name                           = each.value.rule.name
  loadbalancer_id                = azurerm_lb.lb[each.key].id

  protocol                       = each.value.rule.protocol

  frontend_port                  = each.value.rule.frontend_port
  backend_port                   = each.value.rule.backend_port

  frontend_ip_configuration_name = each.value.rule.frontend_ip_configuration_name

  backend_address_pool_ids = [azurerm_lb_backend_address_pool.backend["lb1"].id]

  probe_id = azurerm_lb_probe.probe[each.key].id
}


resource "azurerm_network_interface_backend_address_pool_association" "association" {
  for_each =var.nics

  network_interface_id = data.azurerm_network_interface.nic[each.key].id

  ip_configuration_name = each.value.ip_configuration.name

  backend_address_pool_id =azurerm_lb_backend_address_pool.backend["lb1"].id
}

