inputs = {
  default_location = "france central"
  mgmt_foundation_tfstate = {
    resource_group_name = "rg-sbx-devops-frc-01"
    storage_account_name = "devopsblobstsbx01"
    container_name = "tfstatesbx"
    key = "lz-management/sandbox/foundation.tfstate"
  }
  mxdr_foundation_tfstate = {
    resource_group_name = "rg-sbx-devops-frc-01"
    storage_account_name = "devopsblobstsbx01"
    container_name = "tfstatesbx"
    key = "MxDR/sandbox/foundation.tfstate"
  }
  hub_coreservices_tfstate = {
    resource_group_name = "rg-sbx-devops-frc-01"
    storage_account_name = "devopsblobstsbx01"
    container_name = "tfstatesbx"
    key = "lz-connectivity/sandbox/foundation.tfstate"
  }

  vm_disk = {
    resourcegroupkey       = "mxdr"
    create_option          = "Import"
    os_type                = "Linux"
    source_uri             = "https://stmxdrsbxfrc01.blob.core.windows.net/lcpimage/Log_Collection_Platform_4.0.0.622.vhd"
    storage_account_type   = "PremiumV2_LRS"
    disk_size_gb           = "128"
  }

  mxdr_vm = {
    udr_name        = "rt-mxdr-sbx-frc-01"
    nsg_name        = "nsg-mxdr-sbx-frc-01"
    resourcegroupkey = "mxdr"
    subnet_key      = "mxdr-vm-subnet"
    udr_routes = {
      DefaultRoute = {
        address_prefix         = "0.0.0.0/0"
        next_hop_type          = "VirtualAppliance"
        next_hop_in_ip_address = "10.0.0.4"
      }
    }

    security_rules = {
      # Inbound: Custom
      "AllowSSH" = {
        priority                     = 100
        direction                    = "Inbound"
        access                       = "Allow"
        protocol                     = "Tcp"
        source_port_range            = "*"
        destination_port_range       = "2222"
        source_address_prefix        = "*"
        destination_address_prefixes = ["10.0.16.128/27"]
      }

      # Outbound: Custom
      "AllowCidrBlockHTTPSOutbound" = {
        priority                     = 110
        direction                    = "Outbound"
        access                       = "Allow"
        protocol                     = "Tcp"
        source_port_range            = "*"
        destination_port_range       = "443"
        source_address_prefix        = "10.0.16.128/27"
        destination_address_prefix   = "Internet"
      }
    }

    tags = {
      cloud-platform = "Azure"
      app-name     = "lz-management"
      host-group   = "sandbox"
      environment  = "sandbox"
      owner        = "lz-mgmt"
      CostCenter   = "Not_Defined"
      Project      = "Not_Defined"
      service-type   = "vm"
      Role           = "virtualmachine"
    }
    
    vm_count               = 1
    nic_name_prefix        = "nic-mxdr-vm-sbx-frc-01"
    vm_name_prefix         = "vmmxdrsbx01"
    vm_size                = "Standard_D8s_v4"
    vm_os_disk_caching              = "ReadWrite"
    vm_os_disk_storage_account_type = "Standard_LRS"
    vm_os_disk_size_gb              = 128
    vm_enable_aad_login    = false
    vm_encryption_at_host_enabled = true
    os_managed_disk_id  = "/subscriptions/bffb7cf3-e4c8-470b-9489-dd85cd5fd78d/resourceGroups/rg-mgmt-mxdr-sbx-frc-01/providers/Microsoft.Compute/disks/vmmxdrsbx01-osdisk"
    vm_data_disks = [
      {
        name                 = "vmmxdrsbx01-datadisk"
        size_gb              = 256
        storage_account_type = "Premium_LRS"
        create_option        = "Empty"
        source_resource_id   = null
        encryption_set_id    = null
        lun                  = 0
        caching              = "None"
      }
    ]
    pip_ddos_protection_mode = "Enabled"
    pip_ddos_protection_plan_id = "/subscriptions/bffb7cf3-e4c8-470b-9489-dd85cd5fd78d/resourceGroups/rg-conn-hub-net-sbx-frc-01/providers/Microsoft.Network/ddosProtectionPlans/ddos-conn-hub-sbx-frc-01"
  }

  eventhub_config = {
    namespace_name                  = "eh-mxdr-sbc-fcr-01"
    resourcegroupkey                = "mxdr"
    sku                             = "Standard"
    capacity                        = 2
    auto_inflate_enabled            = true
    maximum_throughput_units        = 20
    public_network_access_enabled   = true
    minimum_tls_version             = "1.2"
    tags = {
      cloud-platform = "Azure"
      app-name     = "lz-management"
      host-group   = "sandbox"
      environment  = "sandbox"
      owner        = "lz-mgmt"
      CostCenter   = "Not_Defined"
      Project      = "Not_Defined"
      service-type   = "Eventhub"
      Role           = "Eventhub"
    }
    event_hubs = {
      "mxdr-firewall" = { partition_count = 10, message_retention = 7 }
      "mxdr-azure-activity" = { partition_count = 10, message_retention = 7 }
      "mxdr-keyvault" = { partition_count = 10, message_retention = 7 }
      "mxdr-app-gateway" = { partition_count = 10, message_retention = 7 }
      "mxdr-bandwidth" = { partition_count = 10, message_retention = 7 }
      "mxdr-kubernetes" = { partition_count = 10, message_retention = 7 }
      "mxdr-api-management" = { partition_count = 10, message_retention = 7 }
    }
    consumer_groups = {
      "cg-firewall-main" = { event_hub_name = "mxdr-firewall", user_metadata = "Firewall logs main group" }
      "cg-activity-log"  = { event_hub_name = "mxdr-azure-activity", user_metadata = "Azure activity logs group" }
      "cg-keyvault-sec"  = { event_hub_name = "mxdr-keyvault", user_metadata = "KeyVault access logs" }
      "cg-app-gateway"   = { event_hub_name = "mxdr-app-gateway", user_metadata = "Application Gateway analytics group" }
    }
  }

  storage_config = {
    resourcegroupkey              = "mxdr"
    storage_name                  = "stmxdrsbxfrc01"
    account_tier                  = "Standard"
    account_replication_type      = "LRS"
    account_kind                  = "StorageV2"
    access_tier                   = "Hot"
    public_network_access_enabled = true
    subnet_key                    = "mxdr-pe-subnet"
    is_manual_connection          = false
    log_categories                = []
    metric_categories             = ["Transaction"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "mxdr"
      host-group     = "nonprod"
      environment    = "nonprod"
      owner          = "mxdr"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-storage"
      Role           = "storage account"
    }
  }


}