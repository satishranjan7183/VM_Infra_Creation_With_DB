data "azurerm_network_interface" "netinter1" {
  for_each = var.nsg1
  name = each.value.nicname
  resource_group_name = each.value.resource_group_name
}

data "azurerm_network_security_group" "nsg1" {
  for_each = var.nsg1
  name = each.key
  resource_group_name = each.value.resource_group_name
}