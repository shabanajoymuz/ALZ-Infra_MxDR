data "azurerm_client_config" "current" {}

data "terraform_remote_state" "mgmt_foundation" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.inputs.mgmt_foundation_tfstate.resource_group_name
    storage_account_name = var.inputs.mgmt_foundation_tfstate.storage_account_name
    container_name       = var.inputs.mgmt_foundation_tfstate.container_name
    key                  = var.inputs.mgmt_foundation_tfstate.key
  }
}