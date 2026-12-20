output "resource_group_name" {
value =  azurerm_resource_group_name.this.name
}
output "resource_group_id" {
  description = "Created Azure Resource Group ID"
  value       = azurerm_resource_group.this.id
}
