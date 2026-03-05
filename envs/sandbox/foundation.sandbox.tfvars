inputs = {
  default_location = "france central"
  mgmt_foundation_tfstate = {
    resource_group_name = "rg-sbx-devops-frc-01"
    storage_account_name = "devopsblobstsbx01"
    container_name = "tfstatesbx"
    key = "lz-management/sandbox/foundation.tfstate"
  }

  resource_groups = {
    "mxdr" = {
      name = "rg-mgmt-mxdr-sbx-frc-01"
      tags = {
        cloud-platform = "Azure"
        app-name     = "mxdr"
        host-group   = "sandbox"
        environment  = "sandbox"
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
      name             = "snet-mxdr-vm-mgmt-sbx-frc-01"
      resourcegroupkey = "networking"
      address_prefix   = "10.0.16.128/27"
    }
    "mxdr-pe-subnet" = {
      name             = "snet-mxdr-pe-mgmt-sbx-frc-01"
      resourcegroupkey = "networking"
      address_prefix   = "10.0.16.160/27"
    }
  }

}
