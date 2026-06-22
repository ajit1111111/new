module "rg_module" {
  source = "../../Modules/Resource_group"
  rgs    = var.prgs
}

module "vnet_module" {
  depends_on = [module.rg_module]

  source = "../../Modules/vnet_subnet"
  vnets  = var.pvnets
}

module "subnet_module" {
  depends_on = [module.vnet_module]

  source  = "../../Modules/subnet"
  subnets = var.pvsubnets
}

module "pip_module" {
  depends_on = [module.rg_module]

  source = "../../Modules/Pip"
  pips   = var.pvpips
}

module "nic_module" {
  depends_on = [
    module.subnet_module,
    module.pip_module
  ]

  source = "../../Modules/Nic"
  nics   = var.pvnics
}

module "keyvault_module" {
  depends_on = [module.rg_module]

  source = "../../Modules/key_vault"
  kvs    = var.pkvs
}

module "secret_module" {
  depends_on = [module.keyvault_module]

  source  = "../../Modules/secret"
  secrets = var.psecrets
}

module "vm_module" {
  depends_on = [
    module.nic_module,
    module.secret_module
  ]

  source = "../../Modules/vm"
  vms    = var.pvms
}
# I love you