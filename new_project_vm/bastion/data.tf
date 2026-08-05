data "azurerm_subnet" "sub_new_data" {
  for_each             = var.bastion_host_new
  name                 = each.value.sub_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "pub_new_data" {
  for_each            = var.bastion_host_new
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name

}
