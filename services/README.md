# MxDR Services Infrastructure

This Terraform configuration creates both compute and messaging infrastructure for the MxDR project, including:

1. **Linux Virtual Machine** - High-performance compute resources
2. **Event Hubs** - Streaming data platform with 7 Event Hubs as per BoM

## Event Hubs Architecture

### Event Hubs Namespace
- **Name**: evhns-mxdr-services
- **SKU**: Standard (configurable)
- **Throughput Units**: 2 (with auto-inflate to 10)
- **Zone Redundancy**: Enabled for high availability

### 7 Event Hubs (as per BoM)
1. **mxdr-telemetry-hub** - Device and system telemetry data
2. **mxdr-logs-hub** - Application and system logs
3. **mxdr-alerts-hub** - Security alerts and notifications
4. **mxdr-incidents-hub** - Incident data and responses
5. **mxdr-analytics-hub** - Analytics and ML processing data
6. **mxdr-reporting-hub** - Reporting and dashboard data
7. **mxdr-integration-hub** - Third-party integrations and APIs

### Consumer Groups
Each Event Hub has multiple consumer groups for independent data processing:
- **analytics** - For analytical processing
- **monitoring** - For real-time monitoring
- **archival** - For long-term data storage
- **realtime** - For immediate response systems

## Linux VM Specifications

## VM Specifications

- **Size**: Standard_D8s_v4 (8 vCPUs, 32 GB RAM)
- **OS Disk**: 128GB Premium SSD (E10 equivalent)
- **Data Disk**: 256GB Premium SSD (E15 equivalent)
- **Operating System**: Ubuntu 22.04 LTS
- **Authentication**: SSH key-based (password authentication disabled)

## Architecture

The configuration creates:

1. **SSH Key Pair** - Automatically generated RSA 4096-bit key
2. **Public IP** - Static Standard SKU with zone redundancy
3. **Network Interface** - With accelerated networking enabled
4. **Network Security Group** - With SSH access rules
5. **Linux Virtual Machine** - With managed identity and monitoring
6. **Managed Disks** - Premium SSD for both OS and data

## Prerequisites

1. Azure CLI installed and authenticated
2. Terraform installed (>= 1.0)
3. Existing Virtual Network and subnet
4. Existing Resource Group (from foundation setup)
5. Appropriate Azure permissions

## Configuration Steps

### 1. Copy Variables File
```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

### 2. Update terraform.tfvars
Edit the file with your specific values:

```hcl
# VM Configuration
vm_name                  = "vm-mxdr-linux-01"
resource_group_name      = "rg-mxdr-foundation"
subnet_name              = "snet-mxdr-application"
virtual_network_name     = "your-vnet-name"
vnet_resource_group_name = "your-vnet-rg"

# Event Hubs Configuration
eventhub_namespace_name = "evhns-mxdr-dev"
eventhub_sku           = "Standard"
eventhub_capacity      = 2

# Security - Add your IP for SSH access
ssh_source_address_prefixes = [
  "10.0.0.0/8",
  "YOUR_PUBLIC_IP/32"  # Replace with your IP
]
```

### 3. Deploy Infrastructure

```powershell
# Initialize Terraform
terraform init

# Review planned changes
terraform plan

# Apply configuration
terraform apply
```

## Security Features

### Authentication
- **SSH Key Only**: Password authentication disabled
- **Azure AD Integration**: Optional Azure AD login support
- **Managed Identity**: System-assigned identity for Azure resource access

### Network Security
- **Network Security Group**: Restricts SSH access to specified IPs
- **Private IP**: Dynamic allocation within specified subnet
- **Accelerated Networking**: Enabled for improved performance

### Disk Encryption
- **Encryption at Host**: Optional disk encryption
- **Premium Storage**: High-performance SSD storage
- **Managed Disks**: Azure-managed disk lifecycle

## Monitoring and Management

### Built-in Monitoring
- **Azure Monitor Agent**: Automatic installation (optional)
- **Boot Diagnostics**: Console access and troubleshooting
- **Dependency Agent**: Application performance monitoring (optional)

### Key Vault Integration
- **SSH Private Key**: Automatically stored in Key Vault (if specified)
- **Secure Access**: Centralized secret management

## Post-Deployment Setup

### Event Hubs Usage

#### 1. Get Connection Information
```powershell
# Get Event Hubs connection string
terraform output -json eventhub_connection_strings

# Get individual Event Hub details
terraform output -json event_hubs

# List all consumer groups
terraform output -json consumer_groups
```

#### 2. Connect to Event Hubs
```bash
# Example using Azure CLI
az eventhubs eventhub list --resource-group rg-mxdr-foundation --namespace-name evhns-mxdr-dev

# Test connection (replace with actual connection string)
az eventhubs eventhub show --resource-group rg-mxdr-foundation \
  --namespace-name evhns-mxdr-dev --name mxdr-telemetry-hub
```

#### 3. Send Test Message
```python
# Python example using azure-eventhub SDK
from azure.eventhub import EventHubProducerClient, EventData

# Use the connection string from Terraform output
connection_str = "Endpoint=sb://..."
client = EventHubProducerClient.from_connection_string(
    connection_str, eventhub_name="mxdr-telemetry-hub"
)

# Send test message
with client:
    event_data_batch = client.create_batch()
    event_data_batch.add(EventData('Test message from MxDR'))
    client.send_batch(event_data_batch)
```

### Linux VM Setup

#### 1. Connect to VM
```bash
# Get connection command from Terraform output
terraform output ssh_connection_command

# Or connect directly
ssh azureuser@<PUBLIC_IP>
```

### 2. Mount Data Disk
```bash
# Create partition on data disk
sudo fdisk /dev/sdc

# Format the partition
sudo mkfs.ext4 /dev/sdc1

# Create mount point
sudo mkdir /mnt/data

# Mount the disk
sudo mount /dev/sdc1 /mnt/data

# Add to fstab for permanent mount
echo '/dev/sdc1 /mnt/data ext4 defaults 0 2' | sudo tee -a /etc/fstab
```

### 3. Configure Applications
The data disk is available at `/mnt/data` for application data storage.

## Outputs

After deployment, the following information is available:

### VM Outputs
- **VM Details**: ID, name, size, admin username
- **Network Info**: Private/public IP addresses, NIC ID
- **Security**: Managed identity details, SSH keys
- **Storage**: OS and data disk information
- **Connection**: SSH command for easy access

### Event Hubs Outputs
- **Namespace Details**: ID, name, FQDN, connection strings
- **Event Hubs**: List of all 7 Event Hubs with their configurations
- **Consumer Groups**: All consumer groups across Event Hubs
- **Access Keys**: Primary and secondary access keys (sensitive)
- **Identity**: Managed identity for secure access

## Cost Optimization

### VM Sizing
- **D8s_v4**: Optimized for compute-intensive workloads
- **Premium SSD**: Balance of performance and cost
- **Zone Placement**: Single zone to avoid cross-zone charges

### Monitoring
- Built-in monitoring helps identify optimization opportunities
- Boot diagnostics for troubleshooting without support costs

## Security Best Practices

1. **Network Access**: Restrict SSH source IPs to known ranges
2. **Key Management**: Use Key Vault for SSH private key storage
3. **Updates**: Enable automatic security updates (included in custom_data)
4. **Monitoring**: Enable Azure Monitor for security insights
5. **Backup**: Consider Azure Backup for data protection

## Troubleshooting

### Common Issues

1. **SSH Connection Failed**
   - Check NSG rules and source IP restrictions
   - Verify subnet has route to internet gateway
   - Check VM is running: `az vm get-instance-view`

2. **Disk Mount Issues**
   - Check disk attachment: `lsblk`
   - Verify partition table: `sudo fdisk -l`
   - Check filesystem: `sudo fsck /dev/sdc1`

3. **Performance Issues**
   - Monitor CPU/Memory: `htop` or Azure Monitor
   - Check disk performance: `iostat -x 1`
   - Network throughput: `iftop`

### Getting Support
- **Boot Diagnostics**: Available in Azure portal
- **Serial Console**: Direct VM console access
- **Azure Monitor**: Performance and health metrics
- **SSH Access**: Direct troubleshooting capability

## Cleanup

To destroy all resources:
```powershell
terraform destroy
```

**Note**: This will delete the VM, disks, and all associated resources. Data on the VM will be permanently lost.