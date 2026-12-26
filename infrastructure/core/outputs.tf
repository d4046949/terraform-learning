output "resource_group_name" {
  value = azurerm_resource_group.core.name
}

output "location" {
  value = azurerm_resource_group.core.location
}

output "virtual_network_id" {
  value = azurerm_virtual_network.core.id
}

output "app_subnet_id" {
  value = azurerm_subnet.app.id
}

output "key_vault_id" {
  value = azurerm_key_vault.core.id
}

output "key_vault_name" {
  value = azurerm_key_vault.core.name
}

output "app_service_plan_id" {
  value = azurerm_service_plan.core.id
}

output "app_service_plan_name" {
  value = azurerm_service_plan.core.name
}

output "key_subnet_name" {
  value = azurerm_subnet.kv.name
}

output "key_subnet_id" {
  value = azurerm_subnet.kv.id
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.core.id
}

output "log_analytics_workspace_name" {
  value = azurerm_log_analytics_workspace.core.name
}

output "azurerm_app_configuration_id" {
  value = azurerm_app_configuration.core.id
}
