variable "rgs" {
    type = map(object({
        rg_name  = string
        location = string
    }))
}

variable "vnets" {
    type = map(object({
        vnet_name           = string
        location            = string
        rg_name             = string
        address_space       = list(string)
    }))
  
}

variable "subnets" {
    type = map(object({
        subnet_name         = string
        rg_name             = string
        vnet_name           = string
        address_prefixes    = list(string)
        nsg_key             = optional(string)   
    }))
  
}

variable "pips" {
    type = map(object({
        pip_name            = string
        location            = string
        rg_name             = string
        allocation_method   = string
    }))
}

variable "nsgs" {
    type = map(object({
        nsg_name  = string
        location  = string
        rg_name   = string
    }))
  }

variable "nsg_rules" {
    type = map(object({
        rule_name                  = string
        nsg_key                    = string
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
        rg_name                    = string
        nsg_name                   = string
    }))
  }

  variable "nsg_subnet_assoc" {
    type = map(object({
        subnet_name = string
        vnet_name   = string
        rg_name     = string
        nsg_name    = string 
    }))
  }

variable "bastions" {
  type = map(object({
    bastion_name = string
    location = string
    rg_name = string
    vnet_name = string
    subnet_name = string
    pip_name = string
    ip_configuration = object({
      name = string
    })
  }))
}


variable "nics" {
  type = map(object({
    nic_name = string
    location = string
    rg_name = string
    subnet_name = string
    vnet_name = string

    ip_configuration = object({
      name = string
      private_ip_address_allocation = string
    })
  }))
}

variable "vms" {
    type = map(object({
        vm_name                   = string
        location                  = string
        rg_name                   = string
        nic_name                  = string
        vm_size                   = string
        admin_username            = string
        admin_password            = string
        disable_password_authentication = bool
        os_disk                   = object({
            caching              = string
            storage_account_type = string
        })
        source_image_reference    = object({
            publisher = string
            offer     = string
            sku       = string
            version   = string
        })
        
    }))
  
}

variable "loadbalancers" {
  type = map(object({
    lb_name  = string
    pip_name = string
    location = string
    rg_name  = string
    sku      = string

    frontend_ip_configuration = object({
      name     = string
      pip_name = string
    })

    backend_pool = object({
      name = string
    })

    probe = object({
      name     = string
      protocol = string
      port     = number
    })

    rule = object({
      name                           = string
      protocol                       = string
      frontend_port                  = number
      backend_port                   = number
      frontend_ip_configuration_name = string
      probe_name                     = string
    })
  }))
}

# variable "nics" {
#     type = map(object({
#         nic_name = string
#         location = string
#         rg_name = string
#         subnet_name = string
#         vnet_name = string
        
#         ip_configuration = object({
#             name = string
#             private_ip_address_allocation = string
#         })
#     }))
  
# }