module "mxdr_subnet" {
  source               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-subnet?ref=main"
  for_each             = var.inputs.subnets
  name                 = each.value.name
  virtual_network_name = data.terraform_remote_state.mgmt_foundation.outputs.vnet_name
  resource_group_name  = data.terraform_remote_state.mgmt_foundation.outputs.rg_name[var.inputs.subnets[each.key].resourcegroupkey]
  address_prefix       = var.inputs.subnets[each.key].address_prefix
  subnet_delegation    = try(each.value.subnet_delegation, null)
}
