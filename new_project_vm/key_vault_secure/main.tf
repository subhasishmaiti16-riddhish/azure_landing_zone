resource "azurerm_key_vault_secret" "vault_secret_new" {
  for_each     = var.secure_new
  name         = each.value.secret_name
  value        = each.value.secret_value
  key_vault_id = data.azurerm_key_vault.key_vault_data_new[each.key].id

}