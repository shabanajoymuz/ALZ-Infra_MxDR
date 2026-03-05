module "mxdr-storage_account" {
  source                              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/storage/terraform-azure-storageaccount?ref=main"
  storage_account_resource_group_name = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.storage_config.resourcegroupkey]
  storage_account_name                = var.inputs.storage_config.storage_name
  storage_account_location            = var.inputs.default_location
  storage_account_tier                = var.inputs.storage_config.account_tier
  storage_account_replication_type    = var.inputs.storage_config.account_replication_type
  storage_account_kind                = var.inputs.storage_config.account_kind
  storage_account_access_tier         = var.inputs.storage_config.access_tier
  storage_account_public_network_access_enabled   = var.inputs.storage_config.public_network_access_enabled 
  storage_account_tags                = var.inputs.storage_config.tags
}

# # Diagnostic settings configuration
module "storage_account_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "diag-storage-account"
  resource_id                = module.mxdr-storage_account.storage_account_id
  log_analytics_workspace_id =  data.terraform_remote_state.mgmt_foundation.outputs.log_analytics_workspace_id

  metric_categories_override = var.inputs.storage_config.metric_categories
  log_categories_override    = var.inputs.storage_config.log_categories
}

# Private Endpoints for Storage Account
module "storage_blob_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-${module.mxdr-storage_account.storage_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.storage_config.resourcegroupkey]
  private_endpoint_subnet_id           = data.terraform_remote_state.mxdr_foundation.outputs.subnet_ids[var.inputs.storage_config.subnet_key]
  private_service_connection_name      = "psc-${module.mxdr-storage_account.storage_account_name}"
  private_connection_resource_id       = module.mxdr-storage_account.storage_account_id
  subresource_names                    = ["blob"]
  is_manual_connection                 = var.inputs.storage_config.is_manual_connection

  private_dns_zone_group = {
    name                 = "default"
    private_dns_zone_ids = [
      data.terraform_remote_state.hub_coreservices.outputs.private_dns_zone_ids["blob_storage"]
    ]
  }

  private_endpoint_tags = var.inputs.storage_config.tags
}

