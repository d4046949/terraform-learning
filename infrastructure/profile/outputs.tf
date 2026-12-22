output "app_service_name" {
  value = azurerm_linux_web_app.app.name
}

output "app_service_hostname" {
  value = azurerm_linux_web_app.app.default_hostname
}

output "app_service_id" {
  value = azurerm_linux_web_app.app.id
}