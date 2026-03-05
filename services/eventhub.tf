module "mxdr_eventhub" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/integration/terraform-azure-eventhub?ref=main"
  namespace_name                = var.inputs.eventhub_config.namespace_name
  location                      = var.inputs.default_location
  resource_group_name           = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.eventhub_config.resourcegroupkey]
  sku                           = var.inputs.eventhub_config.sku
  capacity                      = var.inputs.eventhub_config.capacity
  auto_inflate_enabled          = var.inputs.eventhub_config.auto_inflate_enabled
  maximum_throughput_units      = var.inputs.eventhub_config.maximum_throughput_units
  public_network_access_enabled = var.inputs.eventhub_config.public_network_access_enabled
  minimum_tls_version           = var.inputs.eventhub_config.minimum_tls_version
#   identity_type                 = var.inputs.eventhub_config.identity_type
#   identity_ids                  = var.inputs.eventhub_config.identity_ids
  tags                          = var.inputs.eventhub_config.tags
  event_hubs                    = var.inputs.eventhub_config.event_hubs
  consumer_groups               = var.inputs.eventhub_config.consumer_groups
}
