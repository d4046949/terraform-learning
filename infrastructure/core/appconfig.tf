resource "azurerm_app_configuration" "core" {
  name                = "app-config-core-${var.environment}-jr01"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
  sku                 = "standard"

  public_network_access = "Disabled"

  # CKV_AZURE_184
  local_auth_enabled = false

  # CKV_AZURE_187
  purge_protection_enabled = true

  identity {
    type = "SystemAssigned"
  }

  # Microsoft-managed encryption is used by default.
  # checkov:skip=CKV_AZURE_186:Microsoft-managed encryption is accepted by organisational security policy.
}

resource "azurerm_private_dns_zone" "appconfig" {
  name                = "privatelink.azconfig.io"
  resource_group_name = azurerm_resource_group.core.name
}

# resource "azurerm_private_dns_zone_virtual_network_link" "appconfig" {
#   name                  = "vnet-link-appconfig-${var.environment}"
#   resource_group_name   = azurerm_resource_group.core.name
#   private_dns_zone_name = azurerm_private_dns_zone.appconfig.name
#   virtual_network_id    = azurerm_virtual_network.core.id
# }

resource "azurerm_private_endpoint" "appconfig" {
  name                = "pe-appconfig-core-${var.environment}"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
  subnet_id           = azurerm_subnet.appconfig.id

  private_service_connection {
    name                           = "psc-appconfig-core-${var.environment}"
    private_connection_resource_id = azurerm_app_configuration.core.id
    subresource_names              = ["configurationStores"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name = "appconfig-dns-zone-group"

    private_dns_zone_ids = [
      azurerm_private_dns_zone.appconfig.id
    ]
  }
}
