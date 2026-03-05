# Revised outputs.tf without locals
output "storage_account_name" {
  value = module.mxdr-storage_account.storage_account_name
}


# MxDR Network Security Group
output "mxdr_nsg" {
  description = "MxDR Network Security Group information"
  value = [
    for nsg in module.mxdr_nsg : {
      name = try(nsg.nsg_name, null)
      id   = try(nsg.nsg_id, null)
    }
  ]
}

# MxDR Virtual Machines
# output "mxdr_vms" {
#   description = "MxDR Virtual Machines information"
#   value = [
#     for idx, vm in module.mxdr_vms : {
#       name       = try(vm.vm_name, null)
#       id         = try(vm.vm_id, null)
#       private_ip = try(module.mxdr_vm_nic[idx].nic_private_ip_address, null)
#     }
#   ]
# }

# MxDR Network Interfaces
output "mxdr_nics" {
  description = "MxDR Network Interfaces information"
  value = [
    for nic in module.mxdr_vm_nic : {
      name       = try(nic.nic_name, null)
      id         = try(nic.nic_id, null)
      private_ip = try(nic.nic_private_ip_address, null)
    }
  ]
}

output "namespace_id" {
  description = "The ID of the Event Hubs Namespace"
  value       = module.mxdr_eventhub.namespace_id
}

output "namespace_name" {
  description = "The name of the Event Hubs Namespace"
  value       = module.mxdr_eventhub.namespace_name
}

output "namespace_fqdn" {
  description = "The fully qualified domain name of the Event Hubs Namespace"
  value       = module.mxdr_eventhub.namespace_fqdn
}

output "event_hubs" {
  description = "Map of created Event Hubs with their details"
  value       = module.mxdr_eventhub.event_hubs
}

output "event_hub_names" {
  description = "List of Event Hub names"
  value       = module.mxdr_eventhub.event_hub_names
}

output "event_hub_ids" {
  description = "List of Event Hub IDs"
  value       = module.mxdr_eventhub.event_hub_ids
}

output "consumer_groups" {
  description = "Map of created Consumer Groups with their details"
  value       = module.mxdr_eventhub.consumer_groups
}

output "consumer_group_names" {
  description = "List of Consumer Group names"
  value       = module.mxdr_eventhub.consumer_group_names
}

output "consumer_group_ids" {
  description = "List of Consumer Group IDs"
  value       = module.mxdr_eventhub.consumer_group_ids
}
