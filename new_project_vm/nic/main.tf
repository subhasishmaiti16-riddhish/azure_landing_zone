resource "azurerm_network_interface" "nic_new" {
  for_each = var.network_new
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
  location            = each.value.location

  ip_configuration {
    name                          = "subhasish"
    subnet_id                     = data.azurerm_subnet.sub_new_data[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}
