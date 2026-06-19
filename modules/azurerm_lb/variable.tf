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