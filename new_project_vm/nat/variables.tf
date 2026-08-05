variable "nat_gw_new" {
  type = map(object({
    nat_name                = string
    location                = string
    rg_name                 = string
    sku_name                = string
    idle_timeout_in_minutes = number
    zones                   = list(string)
  }))

}