data "azurerm_client_config" "current" {}

data "terraform_remote_state" "mxdr_foundation" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.inputs.mxdr_foundation_tfstate.resource_group_name
    storage_account_name = var.inputs.mxdr_foundation_tfstate.storage_account_name
    container_name       = var.inputs.mxdr_foundation_tfstate.container_name
    key                  = var.inputs.mxdr_foundation_tfstate.key
  }
}

data "terraform_remote_state" "mgmt_foundation" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.inputs.mgmt_foundation_tfstate.resource_group_name
    storage_account_name = var.inputs.mgmt_foundation_tfstate.storage_account_name
    container_name       = var.inputs.mgmt_foundation_tfstate.container_name
    key                  = var.inputs.mgmt_foundation_tfstate.key
  }
}

data "terraform_remote_state" "hub_coreservices" {
  backend = "azurerm"

  config = {
    resource_group_name  = var.inputs.hub_coreservices_tfstate.resource_group_name
    storage_account_name = var.inputs.hub_coreservices_tfstate.storage_account_name
    container_name       = var.inputs.hub_coreservices_tfstate.container_name
    key                  = var.inputs.hub_coreservices_tfstate.key
  }
}


# data "azurerm_key_vault_secret" "mxdr_vm_admin_user" {
#   name         = "vmmxdrsbx01-admin-user" 
#   key_vault_id = data.terraform_remote_state.mgmt_foundation.outputs.keyvault_id
# }

# data "azurerm_key_vault_secret" "mxdr_vm_admin_password" {
#   name         = "vmmxdrsbx01-admin-password" 
#   key_vault_id = data.terraform_remote_state.mgmt_foundation.outputs.keyvault_id
# }