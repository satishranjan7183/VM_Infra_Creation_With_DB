resource "azurerm_linux_virtual_machine" "vm1" {
  for_each = var.vm1map
  name= each.key
  location = each.value.location
  size = each.value.size
  resource_group_name = each.value.resource_group_name
  network_interface_ids = [data.azurerm_network_interface.netinter1[each.key].id,]
  admin_username = each.value.admin_username
  admin_password = each.value.admin_password
  disable_password_authentication = each.value.disable_password_authentication
  os_disk {
    storage_account_type = "Standard_LRS"
    caching = "ReadWrite"
  }
    source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}