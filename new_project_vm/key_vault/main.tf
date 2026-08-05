resource "azurerm_key_vault" "key_vault_new" {
  for_each            = var.key_new
  name                = each.value.key_name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  tenant_id = data.azurerm_client_config.current.tenant_id
  sku_name  = "standard"

  purge_protection_enabled   = false
  soft_delete_retention_days = 7 # Maximum 90 days
  rbac_authorization_enabled = false
}

resource "azurerm_key_vault_access_policy" "policy" {
  for_each     = var.key_new
  key_vault_id = azurerm_key_vault.key_vault_new[each.key].id

  tenant_id = data.azurerm_client_config.current.tenant_id
  object_id = data.azurerm_client_config.current.object_id

  secret_permissions = [
    "Get",
    "List",
    "Set",
    "Delete"
  ]
}

# resource "azurerm_key_vault_secret" "vault_secret_new" {
#   for_each     = var.key_new
#   name         = each.value.secret_name
#   value        = each.value.secret_value
#   key_vault_id = data.azurerm_key_vault.key_vault_data_new[each.key].id

#   depends_on = [
#     azurerm_key_vault_access_policy.policy
#   ]
# }