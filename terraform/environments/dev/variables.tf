variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "subscription_id" {
  description = "Azure Subscription ID"
  type        = string
}
variable "storage_account_name" {
  type = string
}
variable "storage_replication_type" {
  description = "Storage replication type"
  type        = string
  default     = "LRS"

  validation {
    condition = contains(
      ["LRS", "ZRS", "GRS", "GZRS"],
      var.storage_replication_type
    )

    error_message = "Use LRS, ZRS, GRS, or GZRS."
  }
}

variable "container_name" {
  description = "Blob Container name"
  type        = string
  default     = "appdata"

  validation {
    condition = (
      length(var.container_name) >= 3 &&
      length(var.container_name) <= 63 &&
      can(regex("^[a-z0-9]+(-[a-z0-9]+)*$", var.container_name))
    )

    error_message = "Container name must be 3-63 characters, lowercase letters, numbers, and hyphens."
  }
}
