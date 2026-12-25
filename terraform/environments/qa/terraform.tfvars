

resource_group_name = "rg-azure-qa-001"
location            = "Central India"
environment         = "qa"
project_name        = "azure-learning"

vm_size        = "Standard_B2s"
admin_username = "azureadmin"

vnet_address_space     = ["10.20.0.0/16"]
subnet_address_prefix  = ["10.20.1.0/24"]

ssh_allowed_source_cidr = "YOUR_PUBLIC_IP/32"
