resource "azurerm_resource_group" "this" {
  name     = var.resource_group_name
  location = var.location
}

# Common tags

locals {
  common_tags = {
    project     = var.project_name
    environment = var.environment
    managed_by  = "Terraform"
    owner       = "DevOps"
  }
}

# Existing Resource Group

data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

# Azure Storage Account

resource "azurerm_storage_account" "storage" {

  name                = var.storage_account_name
  resource_group_name = data.azurerm_resource_group.existing.name
  location            = data.azurerm_resource_group.existing.location

  account_tier             = "Standard"
  account_replication_type = var.storage_replication_type

  min_tls_version                 = "TLS1_2"
  enable_https_traffic_only      = true
  allow_nested_items_to_be_public = false

  tags = local.common_tags

  lifecycle {
    prevent_destroy = true
  }
}

# Azure Blob Container

resource "azurerm_storage_container" "container" {

  name                  = var.container_name
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}
