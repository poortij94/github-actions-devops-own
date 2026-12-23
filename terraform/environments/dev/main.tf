resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}



# Existing Resource Group

data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

# Azure Storage Account

resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.this.name
  location                 = azurerm_resource_group.this.location
  account_tier             = "Standard"
  account_replication_type = var.storage_replication_type

  min_tls_version                 = "TLS1_2"
}

# Azure Blob Container

resource "azurerm_storage_container" "container" {

  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}

module "linux_vm" {
  source = "../../modules/linux-vm"

  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  project_name        = var.project_name

  vm_size        = var.vm_size
  admin_username = var.admin_username

  admin_ssh_public_key = var.admin_ssh_public_key

  vnet_address_space      = var.vnet_address_space
  subnet_address_prefix  = var.subnet_address_prefix
  ssh_allowed_source_cidr = var.ssh_allowed_source_cidr

  tags = local.common_tags
  depends_on = [azurerm_resource_group.this]
}
