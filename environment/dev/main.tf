
module "rg1module" {
  source = "../../module/1_resource_group"
  rg_child_map = var.rg_parent_map_module
}

module "vnet1module" {
  source     = "../../module/2_virtual_network"
  vnet1map   = var.vnet1mapmodule
  depends_on = [module.rg1module]

}
module "sub1module" {
  source     = "../../module/3_subnet"
  sub1map    = var.sub1mapmodule
  depends_on = [module.vnet1module, module.rg1module]
}

module "pub1module" {
  source     = "../../module/1.1_public_ip"
  pub1map    = var.pub1mapmodule
  depends_on = [module.rg1module]
}

module "nic1module" {
  source     = "../../module/4_virtual_networkcard"
  nic1map    = var.nic1mapmodule
  depends_on = [module.vnet1module, module.rg1module,module.pub1module,module.sub1module]
}

module "vm1module" {
  source     = "../../module/5_virtual_machine"
  vms     = var.vm1mapmodule
  depends_on = [module.rg1module, module.nic1module, module.vnet1module, module.sub1module, module.keyvault1module]
}

module "nsg1module" {
  source     = "../../module/11_nsg"
  nsg1       = var.nsg1mapmodule  
  depends_on = [ module.rg1module]
}

module "bastion1module" {
  source     = "../../module/6_azure_bastion"
  bastion1map     = var.bastion1mapmodule  
  depends_on = [ module.vnet1module,module.sub1module,module.pub1module ]
}

module "keyvault1module" {
  source     = "../../module/7_key_vault"
  key_vaults     = var.keyvault1mapmodule  
  db_username = var.db_username
  depends_on = [ module.rg1module]
}


module "sqlserver1module" {
  source     = "../../module/8_dbserver"
  sqlserver1map     = var.sqlserver1mapmodule  
  depends_on = [ module.rg1module, module.keyvault1module]
}

module "sqldb1module" {
  source     = "../../module/9_dbclient"
  sqldb1map     = var.sqldb1mapmodule  
  depends_on = [ module.sqlserver1module]
}

module "dbfirewall1module" {
  source = "../../module/10_dbfirewall"
  dbfirewall1map = var.dbfirewall1mapmodule
  depends_on = [ module.sqlserver1module]
  
}

