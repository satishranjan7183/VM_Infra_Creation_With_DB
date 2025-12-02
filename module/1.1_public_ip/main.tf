variable "pub1map" {
  type = map(any)
}
resource "azurerm_public_ip" "pub1" {
    for_each = var.pub1map
    name = each.key
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    allocation_method = each.value.allocation_method
  
}