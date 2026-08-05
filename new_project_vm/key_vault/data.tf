data "azurerm_client_config" "current" {}

# data "azurerm_key_vault" "key_vault_data_new" {
#   for_each            = var.key_new
#   name                = each.value.key_name
#   resource_group_name = each.value.rg_name
# }