rgs={
    "rg1" = {
        rg_name  = "rg-dev-001"
        location = "korea central"
    }
}

vnets={
    "vnet1" = {
        vnet_name     = "vnet-dev-001"
        location      = "korea central"
        rg_name       = "rg-dev-001"
        address_space = ["10.0.0.0/24"]

    }
}

subnets={
    "subnet1" = {
        subnet_name      = "subnet-dev-001"
        rg_name          = "rg-dev-001"
        vnet_name        = "vnet-dev-001"
        address_prefixes = ["10.0.0.64/26"]
        nsg_key           = "nsg1"
    }

    "subnet2" = {
        subnet_name      = "AzureBastionSubnet"
        rg_name          = "rg-dev-001"
        vnet_name        = "vnet-dev-001"
        address_prefixes = ["10.0.0.0/26"]
    }

}

pips={
    "pip1" = {
        pip_name          = "pip-bastion-001"
        location          = "korea central"
        rg_name           = "rg-dev-001"
        allocation_method = "Static"
    }
    "pip2" = {
        pip_name          = "pip-lb-001"
        location          = "korea central"
        rg_name           = "rg-dev-001"
        allocation_method = "Static"
    }
}

nsgs ={
    "nsg1" = {
        nsg_name                = "nsg-dev-001"
        location                = "korea central"
        rg_name                 = "rg-dev-001"
    }
}

nsg_rules ={
    "ssh" = {
        rule_name                  = "AllowSSH"
        nsg_key                    = "nsg1"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        rg_name                    = "rg-dev-001"
        nsg_name                   = "nsg-dev-001"
    }
     http = {
    rule_name                  = "AllowHTTP"
    nsg_key                    = "nsg1"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
    rg_name                    = "rg-dev-001"
    nsg_name                   = "nsg-dev-001"
  }
}

nsg_subnet_assoc ={
    "assoc1" = {
        subnet_name = "subnet-dev-001"
        vnet_name   = "vnet-dev-001"
        rg_name     = "rg-dev-001"
        nsg_name    = "nsg-dev-001"
    }
}


bastions = {
    "bastion1" = {
        bastion_name      = "bastion-dev-001"
        location          = "korea central"
        rg_name           = "rg-dev-001"
        subnet_name       = "AzureBastionSubnet"
        vnet_name         = "vnet-dev-001"
        pip_name          = "pip-bastion-001"
        ip_configuration  = {
            name = "configuration"
        }
    }
}


nics = {
    "nic1" = {
        nic_name           = "nic-dev-vm-001"
        location           = "korea central"
        rg_name            = "rg-dev-001"
        subnet_name        = "subnet-dev-001"
        vnet_name          = "vnet-dev-001"
        pip_name           = "pip-lb-001"
        ip_configuration   = {
            name = "internal"
            private_ip_address_allocation ="Dynamic"
        }
    }
 "nic2" = {
        nic_name           = "nic-dev-vm-002"
        location           = "korea central"
        rg_name            = "rg-dev-001"
        subnet_name        = "subnet-dev-001"
        vnet_name          = "vnet-dev-001"
        pip_name           = "pip-lb-001"
        ip_configuration   = {
            name = "internal"
            private_ip_address_allocation ="Dynamic"
        }
    }

}

vms = {
    "vm1" = {
        vm_name                = "vm-dev-001"
        location               = "korea central"
        rg_name                = "rg-dev-001"
        nic_name               = "nic-dev-vm-001"
        vm_size                = "Standard_D2s_v3"
        admin_username         = "surendra"
        admin_password         = "surendra@123"
        disable_password_authentication = false
        os_disk                = {
            caching              = "ReadWrite"
            storage_account_type = "Standard_LRS"
        }
        source_image_reference = {
            publisher = "Canonical"
            offer     = "0001-com-ubuntu-server-jammy"
            sku       = "22_04-lts"
            version   = "latest"
        }
    }

    "vm2" = {
        vm_name                = "vm-dev-002"
        location               = "korea central"
        rg_name                = "rg-dev-001"
        nic_name               = "nic-dev-vm-002"
        vm_size                = "Standard_E2s_v3"
        admin_username         = "surendra"
        admin_password         = "surendra@123"
        disable_password_authentication = false
        os_disk                = {
            caching              = "ReadWrite"
            storage_account_type = "Standard_LRS"
        }
        source_image_reference = {
            publisher = "Canonical"
            offer     = "0001-com-ubuntu-server-jammy"
            sku       = "22_04-lts"
            version   = "latest"
        }
    }
}

loadbalancers = {

  lb1 = {
    lb_name  = "lb-dev-001"
    pip_name = "pip-lb-001"
    location = "korea central"
    rg_name  = "rg-dev-001"
    sku      = "Standard"

    frontend_ip_configuration = {
      name     = "frontend-ip"
      pip_name = "pip-lb-001"
    }

    backend_pool = {
      name = "backend-pool"
    }

    probe = {
      name     = "health-probe"
      protocol = "Tcp"
      port     = 80
    }

    rule = {
      name                           = "http-rule"
      protocol                       = "Tcp"
      frontend_port                  = 80
      backend_port                   = 80
      frontend_ip_configuration_name = "frontend-ip"
      probe_name                     = "health-probe"
    }
  }
}