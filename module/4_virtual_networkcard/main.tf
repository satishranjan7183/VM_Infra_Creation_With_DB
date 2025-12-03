resource "azurerm_network_interface" "nic1" {
  for_each = var.nic1map
  location = each.value.location
  resource_group_name = each.value.resource_group_name
  name = each.key   
  ip_configuration {
    name = "internal"
    private_ip_address_allocation = "Dynamic"
    subnet_id = data.azurerm_subnet.datablocksub1[each.key].id
    public_ip_address_id = data.azurerm_public_ip.datablockpub1[each.key].id
  }
}