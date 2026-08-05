resource "azurerm_nat_gateway" "nat_new" {
  for_each                = var.nat_gw_new
  name                    = each.value.nat_name
  location                = each.value.location
  resource_group_name     = each.value.rg_name
  sku_name                = each.value.sku_name
  idle_timeout_in_minutes = each.value.idle_timeout_in_minutes
  zones                   = each.value.zones

}