# Common variables

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "environment" {
  type = string
}

variable "project_name" {
  type = string
}

# Storage Account variables

variable "storage_account_name" {
  type = string
}

variable "storage_replication_type" {
  type    = string
  default = "LRS"
}

variable "container_name" {
  type = string
}

# VM variables

variable "vm_size" {
  type    = string
  default = "Standard_B2s"
}

variable "admin_username" {
  type    = string
  default = "azureadmin"
}

variable "admin_ssh_public_key" {
  type      = string
  sensitive = true
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.10.0.0/16"]
}

variable "subnet_address_prefix" {
  type    = list(string)
  default = ["10.10.1.0/24"]
}

variable "ssh_allowed_source_cidr" {
  type = string
}
