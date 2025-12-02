
resource "azurerm_subnet" "sub1" {
    for_each = var.sub1map
    name = each.key
    virtual_network_name = each.value.virtual_network_name
    resource_group_name = each.value.resource_group_name
    address_prefixes = each.value.address_prefixes
}