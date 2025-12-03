resource "azurerm_resource_group" "rg1" {
  for_each = var.rg_child_map  
  name = each.key
  location = each.value
}