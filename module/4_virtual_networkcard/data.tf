data "azurerm_subnet" "datablocksub1" {
  for_each = var.nic1map
  virtual_network_name = each.value.virtual_network_name
  resource_group_name = each.value.resource_group_name
  name = each.value.sname
}

# data "azurerm_public_ip" "datablockpub1" {
#   for_each = var.nic1map
#   name = each.value.pipname
#   resource_group_name = each.value.resource_group_name
# }