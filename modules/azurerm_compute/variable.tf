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