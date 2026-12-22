output "resource_group_name" {
  description = "Created Azure Resource Group Name"
  value       = azurerm_resource_group.this.name
}

output "resource_group_id" {
  description = "Created Azure Resource Group ID"
  value       = azurerm_resource_group.this.id
}
output "storage_account_name" {
  description = "Created Storage Account name"
  value       = azurerm_storage_account.storage.name
}

output "storage_account_id" {
  description = "Storage Account resource ID"
  value       = azurerm_storage_account.storage.id
}

output "storage_primary_endpoint" {
  description = "Storage Account primary Blob endpoint"
  value       = azurerm_storage_account.storage.primary_blob_endpoint
}

output "container_name" {
  description = "Created Blob Container name"
  value       = azurerm_storage_container.container.name
}
