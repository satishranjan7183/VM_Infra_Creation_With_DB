rg1mapmodule = {
  moto2g_rg2 = "canada central"
}

st1mapmodule = {
  str1582024 = {
    location                 = "canada central"
    resource_group_name      = "moto2g_rg2"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet1mapmodule = {
  vnet11 = {
    location            = "canada central"
    resource_group_name = "moto2g_rg2"
    address_space       = ["10.0.0.0/16"]
  }
}

sub1mapmodule = {
  sub11 = {
    virtual_network_name = "vnet11"
    resource_group_name  = "moto2g_rg2"
    address_prefixes     = ["10.0.0.0/24"]
  }
}

pub1mapmodule = {
  pub11 = {
    resource_group_name = "moto2g_rg2"
    location            = "canada central"
    allocation_method   = "Static"
  }
}


nic1mapmodule = {
  nic11 = {
    location            = "canada central"
    resource_group_name = "moto2g_rg2"
    #  ip_configuration = {
    sname                         = "sub11"
    pipname                       = "pub11"
    name                          = "internal"
    private_ip_address_allocation = "Dynamic"
    virtual_network_name          = "vnet11"
    address_prefixes              = ["10.0.0.3/25"]
    #  subnet_id = data.azurerm_subnet.datablocksub1[each.key].id
    #  public_ip_address_id = data.azurerm_public_ip.datablockpub1[each.key].id
    #  }
  }
}

vm1mapmodule = {
  vm11 = {
    location             = "canada central"
    size                 = "Standard_F2"
    resource_group_name  = "moto2g_rg2"
    admin_username       = "admin123"
    admin_password       = "Admin123"
    disable_password_authentication = "false"
    namedata             =  "nic11"
  }
}