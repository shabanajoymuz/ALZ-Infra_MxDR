variable "inputs" {
  description = "Base input object for all modules and remote state configs"
  type = object({
    mgmt_foundation_tfstate = object({
      resource_group_name  = string
      storage_account_name = string
      container_name       = string
      key                  = string
    })
    resource_groups = map(object({
      name = string
      tags = map(string)
    }))
    subnets = map(object({
      name                = string
      resourcegroupkey    = string
      address_prefix      = string
      subnet_delegation   = optional(any)
    }))
    default_location = string
  })
}
