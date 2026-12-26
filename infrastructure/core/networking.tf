resource "azurerm_virtual_network" "core" {
  name                = "vnet-core-${var.environment}"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
  address_space       = ["10.0.0.0/16"]
}

# checkov:skip=CKV2_AZURE_31
resource "azurerm_subnet" "app" {
  name                 = "snet-app"
  resource_group_name  = azurerm_resource_group.core.name
  virtual_network_name = azurerm_virtual_network.core.name
  address_prefixes     = ["10.0.1.0/24"]

  delegation {
    name = "app-service-delegation"

    service_delegation {
      name = "Microsoft.Web/serverFarms"

      actions = [
        "Microsoft.Network/virtualNetworks/subnets/action"
      ]
    }
  }
}

# checkov:skip=CKV2_AZURE_31
resource "azurerm_subnet" "kv" {
  name                 = "snet-kv"
  resource_group_name  = azurerm_resource_group.core.name
  virtual_network_name = azurerm_virtual_network.core.name
  address_prefixes     = ["10.0.2.0/24"]
}

# checkov:skip=CKV2_AZURE_31
resource "azurerm_subnet" "appconfig" {
  name                 = "snet-appconfig"
  resource_group_name  = azurerm_resource_group.core.name
  virtual_network_name = azurerm_virtual_network.core.name
  address_prefixes     = ["10.0.3.0/24"]
}


# NSG for App Service subnet
resource "azurerm_network_security_group" "app" {
  name                = "nsg-app-${var.environment}"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
}

# NSG for Key Vault subnet
resource "azurerm_network_security_group" "kv" {
  name                = "nsg-kv-${var.environment}"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
}

# NSG for App Configuration subnet
resource "azurerm_network_security_group" "appconfig" {
  name                = "nsg-appconfig-${var.environment}"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
}
