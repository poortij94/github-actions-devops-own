
subscription_id = "be2f0edf-8205-4e86-8d5e-4b81fe09d1da"
tenant_id       = "5fdfde6e-d2ea-4581-a9c3-0ea8798ed375"
resource_group_name = "rg-test"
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
