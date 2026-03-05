module "mxdr_udr" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-udr?ref=main"
  udr_name                = var.inputs.mxdr_vm.udr_name
  udr_location            = var.inputs.default_location
  udr_resource_group_name = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.mxdr_vm.resourcegroupkey]
  udr_routes              = var.inputs.mxdr_vm.udr_routes

  subnet_associations = {
    "mxdr-subnet" = {
      subnet_id = data.terraform_remote_state.mxdr_foundation.outputs.subnet_ids[var.inputs.mxdr_vm.subnet_key]
    }
  }

  udr_tags = var.inputs.mxdr_vm.tags
}

# NSG
module "mxdr_nsg" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nsg?ref=main"

  nsg_name            = var.inputs.mxdr_vm.nsg_name
  location            = var.inputs.default_location
  resource_group_name = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.mxdr_vm.resourcegroupkey]
  security_rules      = var.inputs.mxdr_vm.security_rules
  subnet_id           = data.terraform_remote_state.mxdr_foundation.outputs.subnet_ids[var.inputs.mxdr_vm.subnet_key]

  tags = var.inputs.mxdr_vm.tags
}

module "mxdr_vm_pip" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-publicip-dns?ref=main"
  public_ip_name              = "pip-${var.inputs.mxdr_vm.vm_name_prefix}"
  pip_location                = var.inputs.default_location
  pip_resource_group_name     = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.mxdr_vm.resourcegroupkey]
  pip_allocation_method       = try(var.inputs.mxdr_vm.pip_allocation_method, "Static")
  pip_sku                     = try(var.inputs.mxdr_vm.pip_sku, "Standard")
  pip_tags                    = var.inputs.mxdr_vm.tags
  vm_dns_label                = try(var.inputs.mxdr_vm.vm_name_prefix, null)
  pip_ddos_protection_mode    = try(var.inputs.mxdr_vm.pip_ddos_protection_mode, "Enabled")
  pip_ddos_protection_plan_id = try(var.inputs.mxdr_vm.pip_ddos_protection_plan_id, null)
}

module "mxdr_vm_nic" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nic?ref=main"
  count  = var.inputs.mxdr_vm.vm_count

  nic_name = var.inputs.mxdr_vm.nic_name_prefix
  nic_location            = var.inputs.default_location
  nic_resource_group_name = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.mxdr_vm.resourcegroupkey]

  nic_ip_configurations = [
    {
      name                          = "internal"
      subnet_id                     = data.terraform_remote_state.mxdr_foundation.outputs.subnet_ids[var.inputs.mxdr_vm.subnet_key]
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = module.mxdr_vm_pip.pip_id
    }
  ]

  nic_tags = var.inputs.mxdr_vm.tags
}

# module "mxdr_managed_disk" {
#   source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/storage/terraform-azure-managed-disk?ref=mxdr_vm_module"
#   resource_group_name   = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.vm_disk.resourcegroupkey]
#   location              = var.inputs.default_location
#   disk_name             = "${var.inputs.mxdr_vm.vm_name_prefix}-osdisk"
#   create_option         = var.inputs.vm_disk.create_option
#   os_type               = var.inputs.vm_disk.os_type
#   disk_size_gb          = var.inputs.vm_disk.disk_size_gb
#   source_uri            = var.inputs.vm_disk.source_uri
#   #source_uri = "https://${module.mxdr-storage_account.storage_account_name}.blob.core.windows.net/${var.inputs.vm_disk.container_name}/${var.inputs.vm_disk.vhd_blob_name}"
#   storage_account_type  = var.inputs.vm_disk.storage_account_type
#   storage_account_id    = module.mxdr-storage_account.storage_account_id
#   depends_on = [ module.mxdr-storage_account ]
# }

module "mxdr_vms" {
  source = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/compute/terraform-azure-linux-vm-managed?ref=main"
  count  = var.inputs.mxdr_vm.vm_count

  vm_name                  = var.inputs.mxdr_vm.vm_name_prefix
  vm_location              = var.inputs.default_location
  vm_resource_group_name   = data.terraform_remote_state.mxdr_foundation.outputs.rg_name[var.inputs.mxdr_vm.resourcegroupkey]
  vm_size                  = var.inputs.mxdr_vm.vm_size

  # vm_admin_username        = data.azurerm_key_vault_secret.mxdr_vm_admin_user.value
  # vm_admin_password        = data.azurerm_key_vault_secret.mxdr_vm_admin_password.value
  # vm_disable_password_authentication = false

  vm_network_interface_ids = [module.mxdr_vm_nic[count.index].nic_id]

  vm_os_disk_caching           = var.inputs.mxdr_vm.vm_os_disk_caching
  vm_os_disk_storage_account_type = var.inputs.mxdr_vm.vm_os_disk_storage_account_type
  vm_os_disk_size_gb           = var.inputs.mxdr_vm.vm_os_disk_size_gb

  vm_data_disks                = var.inputs.mxdr_vm.vm_data_disks
  vm_enable_aad_login          = var.inputs.mxdr_vm.vm_enable_aad_login
  vm_identity_type             = "SystemAssigned"
  vm_encryption_at_host_enabled = var.inputs.mxdr_vm.vm_encryption_at_host_enabled

  vm_tags = var.inputs.mxdr_vm.tags

  # Pass OS managed disk ID to create VM from existing custom disk
  os_managed_disk_id = var.inputs.mxdr_vm.os_managed_disk_id
}



