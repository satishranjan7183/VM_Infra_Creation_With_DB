rg_parent_map_module = {
  moto2g_rg2 = "central india"
}

vnet1mapmodule = {
  vnet15 = {
    location            = "central india"
    resource_group_name = "moto2g_rg2"
    address_space       = ["10.0.0.0/16"]
  }
}

sub1mapmodule = {
  sub15 = {
    virtual_network_name = "vnet15"
    resource_group_name  = "moto2g_rg2"
    address_prefixes     = ["10.0.2.0/24"]
  }
  AzureBastionSubnet = {
    virtual_network_name = "vnet15"
    resource_group_name  = "moto2g_rg2"
    address_prefixes     = ["10.0.3.0/24"]
  }
}

pub1mapmodule = {
  pub15 = {
    resource_group_name = "moto2g_rg2"
    location            = "central india"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
    Bstionpubip = {
    resource_group_name = "moto2g_rg2"
    location            = "central india"
    allocation_method   = "Static"
    sku                 = "Standard" 
  }
}


nic1mapmodule = {
  nic15 = {
    location            = "central india"
    resource_group_name = "moto2g_rg2"
    subname                         = "sub15"
    pipname                       = "pub15"
    virtual_network_name          = "vnet15"
    address_prefixes              = ["10.0.0.3/25"]
    }
}

vm1mapmodule = {
  vm15 = {
    location             = "central india"
    size                 = "Standard_D2s_v3"
    resource_group_name  = "moto2g_rg2"
    admin_username       = "admin123"
    admin_password       = "Admin123"
    disable_password_authentication = "false"
    nicname             =  "nic15"
    kv_name       = "keyranjansatish"
    keyvaultsecretname  = "vm-password"
    # availability_set_name = "my-avset"
  }
}


bastion1mapmodule = {
  bastion11 = {
    location              = "central india"
    resource_group_name   = "moto2g_rg2"
    virtual_network_name = "vnet15"
    subnetname = "AzureBastionSubnet"
    publicipname = "Bstionpubip"
   }
}

keyvault1mapmodule = {
  keyranjansatish = {
    location              = "central india"
    rg_name   = "moto2g_rg2"
    keyvaultsecret = "vm-password"
    secretnameadminpassword = "vm-password"
    secretnamedbuser = "dbadmin"
    secretnamedbpassword = "Dbadmin123"
    vmname = "vm15"
  }
}
db_username = "satish"

nsg1mapmodule = {
  sshonlynsg = {
  location = "central india"
  resource_group_name = "moto2g_rg2"
  nicname = "nic15"
}
}

sqlserver1mapmodule = {
  sqlserversatish1 = {
    resource_group_name = "moto2g_rg2"
    location = "central india"
    version = "12.0"
    administrator_login = "sqladminuser"
    administrator_login_password = "sqladmin@123"
    kv_name = "keyranjansatish"
    keyvaultsecretname = "sql-server-password"
  }
}

sqldb1mapmodule = {
  sqlserversatish1 = {
    resource_group_name = "moto2g_rg2"
    location = "central india"
    server_name = "sqlserversatish1"
    sku_name = "Standard"
  }
}

dbfirewall1mapmodule = {
  sqlserversatish1 = {
    resource_group_name = "moto2g_rg2"
    server_name = "sqlserversatish1"
  }
} 