inputs = {
  default_location = "france central"
  mgmt_foundation_tfstate = {
    resource_group_name = "rg-core-services-frc-01"
    storage_account_name = "strtfstatefrc01"
    container_name = "tfstate"
    key = "lz-management/prod/foundation.tfstate"
  }

  resource_groups = {
    "mxdr" = {
      name = "rg-mgmt-mxdr-frc-01"
      tags = {
        cloud-platform = "Azure"
        app-name     = "mxdr"
        host-group   = "production"
        environment  = "production"
        owner        = "mxdr"
        CostCenter   = "Not_Defined"
        Project      = "Not_Defined"
        service-type = "Resource Groups"
        Role         = "Resource Groups"
      }
    }
  }

  subnets = {
    "mxdr-vm-subnet" = {
      name             = "snet-mxdr-vm-mgmt-frc-01"
      resourcegroupkey = "networking"
      address_prefix   = "10.0.16.128/27"
    }
    "mxdr-pe-subnet" = {
      name             = "snet-mxdr-pe-mgmt-frc-01"
      resourcegroupkey = "networking"
      address_prefix   = "10.0.16.160/27"
    }
  }

}
