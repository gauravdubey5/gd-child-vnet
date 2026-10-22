# gd-child-vnet: Azure Virtual Network Terraform Module

This child module creates and manages an Azure Virtual Network (VNet) with customizable address spaces, custom DNS servers, DDoS protection plan integration, and standardized tags.

Part of the **Azure Parent–Child Infrastructure Architecture** under GitHub account `gauravdubey5`.

## Features

- Virtual Network creation with multi-CIDR address space support
- Custom or Azure-provided DNS configuration
- Optional integration with Azure DDoS Protection Plan
- Resource tagging and standardized metadata
- Compatible with Terraform `>= 1.5.0` and AzureRM provider `>= 3.75.0, < 5.0.0`

## Prerequisites

- Existing Resource Group (can be provisioned via `gd-child-rg`)
- Azure CLI or Service Principal authentication

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `name` | Name of the Virtual Network (2-64 characters) | `string` | n/a | yes |
| `resource_group_name` | Name of the parent Resource Group | `string` | n/a | yes |
| `location` | Azure Region for deployment | `string` | n/a | yes |
| `address_space` | List of CIDR address blocks (e.g. `["10.0.0.0/16"]`) | `list(string)` | n/a | yes |
| `dns_servers` | List of custom DNS server IPs | `list(string)` | `[]` | no |
| `ddos_protection_plan_id` | ID of DDoS Protection Plan | `string` | `null` | no |
| `tags` | Map of tags applied to the VNet | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The Resource ID of the Virtual Network |
| `name` | The Name of the Virtual Network |
| `resource_group_name` | The Resource Group name |
| `location` | The Region of the Virtual Network |
| `address_space` | The CIDR address space list |
| `guid` | The GUID of the Virtual Network |

## Example Usage

```hcl
module "vnet" {
  source = "git::https://github.com/gauravdubey5/gd-child-vnet.git?ref=v1.0.0"

  name                = "vnet-enterprise-dev-001"
  resource_group_name = module.rg.name
  location            = module.rg.location
  address_space       = ["10.10.0.0/16"]

  tags = {
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}
```

## Security Considerations

- **Private Networking**: Azure VNets are fully isolated by default.
- **CIDR Planning**: Ensure non-overlapping IP address ranges across hybrid on-premises or peered networks.

## Cost Considerations

- Azure Virtual Networks carry **$0.00 / month** in base provisioning costs.
- Peering, egress, and optional DDoS plans incur their standard Azure rates.

## Testing & Verification

```bash
terraform fmt -check
terraform init -backend=false
terraform validate
terraform test
```
