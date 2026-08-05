resource "azurerm_linux_virtual_machine" "vm_new" {
  for_each            = var.machine_new
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.vm_size
  admin_username      = each.value.admin_username
  admin_password      = data.azurerm_key_vault_secret.vm_pw_data_new[each.key].value
  network_interface_ids = [
    data.azurerm_network_interface.nic_data[each.key].id,
  ]
  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}