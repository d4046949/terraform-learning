resource "azurerm_resource_group" "app" {
  name     = "rg-web-publicapi-jr-01-${var.environment}"
  location = data.terraform_remote_state.core.outputs.location
}

# checkov:skip=CKV_AZURE_66:Failed request tracing deferred pending logging requirements review.
# checkov:skip=CKV_AZURE_63:HTTP logging deferred pending centralised logging configuration.
# checkov:skip=CKV_AZURE_213:Health check configuration deferred pending application health endpoint implementation.
# checkov:skip=CKV_AZURE_17:Client certificate authentication not currently required.
# checkov:skip=CKV_AZURE_18:HTTP version configuration deferred.
# checkov:skip=CKV_AZURE_88:Azure Files not currently required by the application architecture.
# checkov:skip=CKV_AZURE_13:App Service authentication deferred pending application authentication design.
# checkov:skip=CKV_AZURE_65:Detailed error messages deferred pending diagnostic requirements review.
# checkov:skip=CKV_AZURE_78:FTP deployment security configuration deferred.
resource "azurerm_linux_web_app" "app" {
  name                          = "${var.app_name}-${var.environment}"
  location                      = data.terraform_remote_state.core.outputs.location
  resource_group_name           = azurerm_resource_group.app.name
  service_plan_id               = data.terraform_remote_state.core.outputs.app_service_plan_id
  public_network_access_enabled = false

  https_only = true


  identity {
    type = "SystemAssigned"
  }

  site_config {
    always_on = true

    application_stack {
      dotnet_version = "8.0"
    }
  }

  virtual_network_subnet_id = data.terraform_remote_state.core.outputs.app_subnet_id

  app_settings = {
    ASPNETCORE_ENVIRONMENT                      = "Development"
    KEY_VAULT_NAME                              = data.terraform_remote_state.core.outputs.key_vault_name
    APPLICATIONINSIGHTS_CONNECTION_STRING       = azurerm_application_insights.dotnetapp.connection_string
    ApplicationInsightsAgent_EXTENSION_VERSION  = "~3"
    XDT_MicrosoftApplicationInsights_Mode       = "recommended"
    XDT_MicrosoftApplicationInsights_PreemptSdk = "1"
  }
}

resource "azurerm_linux_web_app_slot" "staging" {
  name           = "staging"
  app_service_id = azurerm_linux_web_app.app.id

  https_only                    = true
  public_network_access_enabled = false


  app_settings = {
    ASPNETCORE_ENVIRONMENT                      = "Development"
    KEY_VAULT_NAME                              = data.terraform_remote_state.core.outputs.key_vault_name
    APPLICATIONINSIGHTS_CONNECTION_STRING       = azurerm_application_insights.dotnetapp.connection_string
    ApplicationInsightsAgent_EXTENSION_VERSION  = "~3"
    XDT_MicrosoftApplicationInsights_Mode       = "recommended"
    XDT_MicrosoftApplicationInsights_PreemptSdk = "1"
  }

  identity {
    type = "SystemAssigned"
  }
  site_config {
    always_on = true

    application_stack {
      dotnet_version = "8.0"
    }
  }
}

resource "azurerm_role_assignment" "app_key_vault_read" {
  scope                = data.terraform_remote_state.core.outputs.key_vault_id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_linux_web_app.app.identity[0].principal_id

  depends_on = [
    azurerm_linux_web_app.app
  ]
}

resource "azurerm_application_insights" "dotnetapp" {
  name                = "appi-${var.app_name}-${var.environment}"
  location            = data.terraform_remote_state.core.outputs.location
  resource_group_name = azurerm_resource_group.app.name

  workspace_id     = data.terraform_remote_state.core.outputs.log_analytics_workspace_id
  application_type = "web"
}
