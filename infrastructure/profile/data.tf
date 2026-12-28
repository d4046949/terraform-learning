data "terraform_remote_state" "core" {
  backend = "azurerm"

  config = {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "sttfstate1234567890"
    container_name       = "tfstate"
    key                  = "core.tfstate"

    use_azuread_auth = true
  }
}

