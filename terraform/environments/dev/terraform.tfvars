# Common configuration

resource_group_name = "rg-terraform-dev-001"
location            = "Central India"
environment         = "dev"
project_name        = "azure-learning"

# Storage Account configuration

storage_account_name     = "stazlearn2026xyz"
storage_replication_type = "LRS"
container_name           = "appdata"

# VM configuration

vm_size        = "Standard_B2s"
admin_username = "azureadmin"

vnet_address_space     = ["10.10.0.0/16"]
subnet_address_prefix = ["10.10.1.0/24"]

ssh_allowed_source_cidr = "YOUR_PUBLIC_IP/32"
