data "azurerm_subnet" "bastion_subnet" {
  for_each = var.bastion1map  
  name = "AzureBastionSubnet"
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  =each.value.resource_group_name
}

data "azurerm_public_ip" "pip" {
  for_each = var.bastion1map  
  name                = each.value.publicipname
  resource_group_name = each.value.resource_group_name
}