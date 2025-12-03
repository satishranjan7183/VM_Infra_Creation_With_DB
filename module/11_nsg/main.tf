
resource "azurerm_network_security_group" "nsg1" {
 for_each = var.nsg1   
  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  security_rule {
    name                       = "Allow-SSH-22"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22" # <--- only port no
    source_address_prefix      = "152.58.117.75" 
    destination_address_prefix = "*"
  }
}

resource "azurerm_network_interface_security_group_association" "nic_nsg_association" {
  for_each = var.nsg1   
  network_interface_id      = data.azurerm_network_interface.netinter1[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg1[each.key].id
}
