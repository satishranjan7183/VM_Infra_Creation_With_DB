
module "rg1module" {
  source = "../../module/1_resource_group"
  rg1map = var.rg1mapmodule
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
  vm1map     = var.vm1mapmodule
  depends_on = [module.rg1module, module.nic1module, module.vnet1module, module.sub1module]
}

module "str1module" {
  source     = "../../module/storage_account"
  str1map    = var.st1mapmodule
  depends_on = [module.rg1module]
}