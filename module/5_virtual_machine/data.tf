data "azurerm_network_interface" "netinter1" {
  for_each = var.vm1map
  name = each.value.namedata
  resource_group_name = each.value.resource_group_name
}
