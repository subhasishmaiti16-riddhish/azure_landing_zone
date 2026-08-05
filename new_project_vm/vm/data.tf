data "azurerm_key_vault" "key_vm_data_new" {
  for_each            = var.machine_new
  name                = each.value.key_name
  resource_group_name = each.value.rg_name
}


data "azurerm_network_interface" "nic_data" {
  for_each            = var.machine_new
  name                = each.value.nic_name
  resource_group_name = each.value.rg_name
}

data "azurerm_key_vault_secret" "vm_pw_data_new" {
  for_each     = var.machine_new
  name         = each.value.secret_name
  key_vault_id = data.azurerm_key_vault.key_vm_data_new[each.key].id
}