resource "azurerm_service_plan" "core" {
  name                = "asp-core-${var.environment}-jr01"
  location            = azurerm_resource_group.core.location
  resource_group_name = azurerm_resource_group.core.name

  os_type  = "Linux"
  sku_name = "S1"

}
