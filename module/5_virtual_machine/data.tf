data "azurerm_network_interface" "netinter1" {
  for_each = var.vms
  name = each.value.nicname
  resource_group_name = each.value.resource_group_name
}


data "azurerm_key_vault" "kv" {
  for_each            = var.vms
  name                = each.value.kv_name
  resource_group_name = each.value.resource_group_name
}