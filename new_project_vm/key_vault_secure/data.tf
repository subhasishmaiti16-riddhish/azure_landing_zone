data "azurerm_key_vault" "key_vault_data_new" {
  for_each            = var.secure_new
  name                = each.value.key_name
  resource_group_name = each.value.rg_name
}