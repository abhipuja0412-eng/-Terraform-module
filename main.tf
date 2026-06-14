module "resourcegroup" {
  source             = "./Terraform_module_resourcegroup_block"
  resourcegroup_name = "Divyu"
  location           = "East US"

}
module "storageaccount" {
  source              = "./Terraform_module_storageaccount_block"
  resourcegroup_name  = module.resourcegroup.rg_name_output
  location            = module.resourcegroup.location_output
  storageaccount_name = "stacc"

}
module "vertualnetwork" {
  source             = "./network"
  resourcegroup_name = module.resourcegroup.rg_name_output
  location           = module.resourcegroup.location_output
  vnet_name          = "dev-vnet001"
  app_subnet         = "app-subnet"
  db_subnet          = "db-subnet"

}
module "networkcard" {
  source             = "./network interface card"
  resourcegroup_name = module.resourcegroup.rg_name_output
  location           = module.resourcegroup.location_output
  nic_name           = "abhi_nic008"
  app_subnetid       = module.vertualnetwork.app_subnetid_output
  pip_id             = module.publicip.pip_id_output
}

module "publicip" {
  source             = "./publicip"
  resourcegroup_name = module.resourcegroup.rg_name_output
  location           = module.resourcegroup.location_output
  pip_name           = "abhi_pip001"
}
module "nsg" {
  source             = "./securitygroup"
  resourcegroup_name = module.resourcegroup.rg_name_output
  location           = module.resourcegroup.location_output
  app_subnetid       = module.vertualnetwork.app_subnetid_output
  nsg_name           = "abhi-nsg1996"
}
module "vm" {
  source             = "./virtual machine"
  resourcegroup_name    = module.resourcegroup.rg_name_output
  location              = module.resourcegroup.location_output
  vm_name               = "abhi-vm0801"
  image_publisher       = "Canonical"
  image_offer           = "0001-com-ubuntu-server-focal"
  image_sku             = "20_04-lts-gen2"
  image_version         = "latest"
  vm_size               = "Standard_D2s_v7"
  admin_username        = "prodadmin"
  admin_password        = "Prod@Secure#2026!"
  interface_ids         = module.networkcard.nic_id_output
}
