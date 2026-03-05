module "mxdr_rgs" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-resourcegroup?ref=main"
  for_each            = var.inputs.resource_groups
  name                = each.value.name
  location            = var.inputs.default_location
  tags                = each.value.tags
}