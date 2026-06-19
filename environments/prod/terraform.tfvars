resource_groups={
    "rg1" = {
        rg_name  = "rg-prod-001"
        location = "korea central"
    }
}

virtual_networks={
    "vnet1" = {
        vnet_name     = "vnet-prod-001"
        location      = "korea central"
        rg_name       = "rg-prod-001"
        address_space = ["10.0.0.0/24"]

    }
}

subnets={
    "subnet1" = {
        subnet_name      = "subnet-prod-001"
        rg_name          = "rg-prod-001"
        vnet_name        = "vnet-prod-001"
        address_prefixes = ["10.0.0.0/24"]
    }
}

pips={
    "pip1" = {
        pip_name          = "pip-prod-001"
        location          = "korea central"
        rg_name           = "rg-prod-001"
        allocation_method = "Static"
    }
}