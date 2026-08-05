variable "subnet_new" {
  type = map(object({
    sub_name         = string
    rg_name          = string
    vnet_name        = string
    address_prefixes = list(string)
  }))

}