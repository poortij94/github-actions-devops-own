

module "linux_vm" {
  source = "../../modules/linux-vm"

  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name

  vm_size        = var.vm_size
  admin_username = var.admin_username

  admin_ssh_public_key = var.admin_ssh_public_key

  vnet_address_space     = var.vnet_address_space
  subnet_address_prefix  = var.subnet_address_prefix

  ssh_allowed_source_cidr = var.ssh_allowed_source_cidr

  tags = local.common_tags
}
