# RG_Group Variables Definition Start-------------------------

variable "rg_parent_map_module" {
  type = map(any)
}
# RG_Group Variables Definition end----------------------------------------------

# vnet Variables Definition Start-------------------------
variable "vnet1mapmodule" {
  type = map(any)
}
# vnet Variables Definition end-------------------------

# Subnet Variables Definition Start-------------------------
variable "sub1mapmodule" {
  type = map(any)
}
# subnet Variables Definition end-------------------------

variable "pub1mapmodule" {
  type = map(any)
}
variable "vm1mapmodule" {
  type = map(any)
}

variable "bastion1mapmodule" {
  type = map(any)
}
variable "nic1mapmodule" {
  type = map(any)
}

variable "keyvault1mapmodule" {
  type = map(any)
}
variable "db_username" {
  type = string
}

variable "nsg1mapmodule" {
  type = map(any)
}
variable "sqlserver1mapmodule" {
  type = map(any)
}

variable "sqldb1mapmodule" {
  type = map(any)
}
variable "dbfirewall1mapmodule" {
  type = map(any)
}