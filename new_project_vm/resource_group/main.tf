resource "azurerm_resource_group" "rg_new" {
  for_each = var.resource_group_new
  name     = each.value.rg_name
  location = each.value.location

}