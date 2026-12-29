resource "azurerm_virtual_network" "dev" {
  name                = "vnet-platformlab-dev"
  address_space       = ["10.10.0.0/16"]
  location            = azurerm_resource_group.dev.location
  resource_group_name = azurerm_resource_group.dev.name
  tags                = azurerm_resource_group.dev.tags
}

resource "azurerm_subnet" "app" {
  name                 = "snet-platformlab-dev-app"
  resource_group_name  = azurerm_resource_group.dev.name
  virtual_network_name = azurerm_virtual_network.dev.name
  address_prefixes     = ["10.10.1.0/24"]
}

resource "azurerm_subnet" "data" {
  name                 = "snet-platformlab-dev-data"
  resource_group_name  = azurerm_resource_group.dev.name
  virtual_network_name = azurerm_virtual_network.dev.name
  address_prefixes     = ["10.10.2.0/24"]
}
