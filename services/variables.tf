variable "inputs" {
  description = "All inputs for MXDR modules"
  type = object({
    default_location = string

    mgmt_foundation_tfstate = object({
      resource_group_name  = string
      storage_account_name = string
      container_name       = string
      key                  = string
    })

    mxdr_foundation_tfstate = object({
      resource_group_name  = string
      storage_account_name = string
      container_name       = string
      key                  = string
    })

    hub_coreservices_tfstate = object({
      resource_group_name  = string
      storage_account_name = string
      container_name       = string
      key                  = string
    })

    vm_disk = object({
      resourcegroupkey = string
      create_option    = string
      os_type          = string
      source_uri       = string
      #vhd_blob_name        = string
      #container_name       = string
      storage_account_type = string
      disk_size_gb         = string
    })

    mxdr_vm = object({
      udr_name         = string
      nsg_name         = string
      resourcegroupkey = string
      subnet_key       = string
      udr_routes = map(object({
        address_prefix         = string
        next_hop_type          = string
        next_hop_in_ip_address = string
      }))
      security_rules = map(object({
        priority                     = number
        direction                    = string
        access                       = string
        protocol                     = string
        source_port_range            = string
        destination_port_range       = string
        source_address_prefix        = string
        destination_address_prefix   = optional(string)
        destination_address_prefixes = optional(list(string))
      }))
      tags                            = map(string)
      vm_count                        = number
      nic_name_prefix                 = string
      vm_name_prefix                  = string
      vm_size                         = string
      vm_os_disk_caching              = string
      vm_os_disk_storage_account_type = string
      vm_os_disk_size_gb              = number
      vm_enable_aad_login             = bool
      os_managed_disk_id              = string
      vm_data_disks = optional(list(object({
        name                 = string
        size_gb              = number
        storage_account_type = string
        create_option        = string
        source_resource_id   = string
        encryption_set_id    = string
        lun                  = number
        caching              = string
      })))
      vm_encryption_at_host_enabled = bool
      pip_ddos_protection_mode      = string
      pip_ddos_protection_plan_id   = string
    })

    eventhub_config = object({
      namespace_name                = string
      resourcegroupkey              = string
      sku                           = string
      capacity                      = optional(number)
      auto_inflate_enabled          = optional(bool)
      maximum_throughput_units      = optional(number)
      public_network_access_enabled = optional(bool)
      minimum_tls_version           = optional(string)
      # identity_type                = optional(string)
      # identity_ids                 = optional(list(string))
      tags = map(string)
      event_hubs = map(object({
        partition_count   = number
        message_retention = number
      }))
      consumer_groups = map(object({
        event_hub_name = string
        user_metadata  = optional(string)
      }))
    })

    storage_config = object({
      resourcegroupkey              = string
      storage_name                  = string
      account_tier                  = string
      account_replication_type      = string
      account_kind                  = string
      access_tier                   = string
      public_network_access_enabled = bool
      tags                          = map(string)
      subnet_key                    = string
      is_manual_connection          = bool
      metric_categories             = list(string)
      log_categories                = list(string)
    })

  })
}
