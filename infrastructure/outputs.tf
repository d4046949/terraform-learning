
output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "app_service_plan_id" {
  value = azurerm_service_plan.main.id
}

output "web_app_url" {
  value = "https://${azurerm_linux_web_app.main.default_hostname}"
}

output "key_vault_name" {
  value = azurerm_key_vault.main.name
}

output "web_app_identity" {
  value = azurerm_linux_web_app.main.identity[0].principal_id
}
