resource "azurerm_virtual_network" "vnet_new" {
  for_each            = var.virtual_net_new
  name                = each.value.vnet_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
}