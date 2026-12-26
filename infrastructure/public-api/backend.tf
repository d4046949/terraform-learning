terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstate1234567890"
    container_name       = "tfstate"
    key                  = "public-api.tfstate"

    use_azuread_auth = true
  }
}
