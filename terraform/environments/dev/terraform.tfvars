
subscription_id = "YOUR_AZURE_SUBSCRIPTION_ID"
tenant_id       = "YOUR_AZURE_TENANT_ID"

project_name = "azdevops"
environment  = "dev"

location = "centralindia"

# Change this to a globally unique suffix
name_suffix = "d12345"

vnet_address_space = ["10.10.0.0/16"]

subnets = {
  app  = "10.10.1.0/24"
  data = "10.10.2.0/24"
}

acr_sku = "Basic"
