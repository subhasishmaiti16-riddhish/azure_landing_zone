variable "network_new" {
  type = map(object({
    nic_name  = string
    rg_name   = string
    location  = string
    sub_name  = string
    vnet_name = string
  }))
}