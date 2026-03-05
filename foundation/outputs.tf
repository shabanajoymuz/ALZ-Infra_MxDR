output "rg_name" {
  description = "Map of all rg names"
  value = {
    for key, mod in module.mxdr_rgs :
    key => mod.name
  }
}

output "subnet_ids" {
  description = "Map of all subnet names to their IDs"
  value = {
    for key, mod in module.mxdr_subnet :
    key => mod.id
  }
}