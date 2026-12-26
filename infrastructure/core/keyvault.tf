
data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "core" {
  name                = "kv-myapp-${var.environment}-2345jr12"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
  tenant_id           = data.azurerm_client_config.current.tenant_id
  sku_name            = "standard"

  rbac_authorization_enabled    = true
  public_network_access_enabled = false

  # CKV_AZURE_42
  soft_delete_retention_days = 90

  # CKV_AZURE_110
  purge_protection_enabled = true

  # CKV_AZURE_109
  network_acls {
    default_action = "Deny"
    bypass         = "None"
  }
}

resource "azurerm_private_dns_zone" "keyvault" {
  name                = "privatelink.vaultcore.azure.net"
  resource_group_name = azurerm_resource_group.core.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "keyvault" {
  name                  = "link-keyvault-${var.environment}"
  resource_group_name   = azurerm_resource_group.core.name
  private_dns_zone_name = azurerm_private_dns_zone.keyvault.name
  virtual_network_id    = azurerm_virtual_network.core.id
  registration_enabled  = false
}

resource "azurerm_private_endpoint" "keyvault" {
  name                = "pe-kv-core-${var.environment}"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name
  subnet_id           = azurerm_subnet.kv.id

  private_service_connection {
    name                           = "psc-kv-core-${var.environment}"
    private_connection_resource_id = azurerm_key_vault.core.id
    subresource_names              = ["vault"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name = "keyvault-dns-zone-group"

    private_dns_zone_ids = [
      azurerm_private_dns_zone.keyvault.id
    ]
  }
}
