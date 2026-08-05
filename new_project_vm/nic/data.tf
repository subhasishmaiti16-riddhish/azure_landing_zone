data "azurerm_subnet" "sub_new_data" {
  for_each             = var.network_new
  name                 = each.value.sub_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}
