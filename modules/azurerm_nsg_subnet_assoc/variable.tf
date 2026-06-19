# variable "subnets" {
#   type = map(object({
#     subnet_name = string
#     vnet_name   = string
#     rg_name     = string
#     nsg_key     = optional(string) 
#   }))
# }

# variable "nsgs" {
#   type = map(object({
#     nsg_name = string
#     rg_name  = string

#   }))
# }
variable "nsg_subnet_assoc" {
    type = map(object({
        subnet_name = string
        vnet_name   = string
        rg_name     = string
        nsg_name    = string 
    }))
  }