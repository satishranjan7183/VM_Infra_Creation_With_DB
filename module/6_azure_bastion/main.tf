resource "azurerm_bastion_host" "bastion1" {
  for_each = var.bastion1map
  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  ip_configuration {
    name                 = "configuration"
    subnet_id            = data.azurerm_subnet.bastion_subnet[each.key].id
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}