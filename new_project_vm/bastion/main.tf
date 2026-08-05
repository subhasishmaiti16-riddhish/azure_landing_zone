resource "azurerm_bastion_host" "bastion_new" {
    for_each = var.bastion_host_new
  name                = each.value.bastion_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = data.azurerm_subnet.sub_new_data[each.key].id
    public_ip_address_id = data.azurerm_public_ip.pub_new_data[each.key].id
  }
}