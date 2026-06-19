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