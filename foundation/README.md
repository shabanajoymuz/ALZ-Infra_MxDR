# MxDR Foundation Infrastructure

This Terraform configuration creates the foundation infrastructure for the MxDR project using modular components.

## Resources Created

1. **Resource Group** - A new resource group for MxDR foundation resources
2. **Application Subnet** - Subnet for application tier resources
3. **Database Subnet** - Subnet for database tier resources

Both subnets are created in an existing Virtual Network.

## Prerequisites

1. Azure CLI installed and authenticated
2. Terraform installed (>= 1.0)
3. An existing Virtual Network in Azure
4. Appropriate permissions to create resources in Azure

## Configuration

1. Copy the example variables file:
   ```powershell
   Copy-Item terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` with your actual values:
   - Update `existing_vnet_name` with your VNet name
   - Update `existing_vnet_resource_group` with your VNet's resource group
   - Update subnet CIDR blocks to fit within your VNet address space
   - Adjust other variables as needed

## Deployment

1. Initialize Terraform:
   ```powershell
   terraform init
   ```

2. Review the planned changes:
   ```powershell
   terraform plan
   ```

3. Apply the configuration:
   ```powershell
   terraform apply
   ```

## Important Notes

- **CIDR Blocks**: Ensure the subnet CIDR blocks (`application_subnet_cidr` and `database_subnet_cidr`) are:
  - Within your existing VNet's address space
  - Not overlapping with existing subnets
  - Properly sized for your needs

- **Existing VNet**: The configuration uses a data source to reference your existing VNet. Make sure the VNet name and resource group name are correct.

## Module Structure

This configuration uses the following modules from the `terraform-modules` repository:

- `terraform-azure-resourcegroup` - Creates the resource group
- `terraform-azure-subnet` - Creates the subnets

## Outputs

After successful deployment, the following values will be output:
- Resource group name and ID
- Subnet names and IDs
- Subnet address prefixes

## Cleanup

To destroy the resources:
```powershell
terraform destroy
```

**Note**: This will only destroy the resources created by this configuration (RG and subnets). The existing VNet will not be affected.