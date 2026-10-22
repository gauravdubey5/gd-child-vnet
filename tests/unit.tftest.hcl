# Unit test for gd-child-vnet

mock_provider "azurerm" {}

run "verify_vnet_plan" {
  command = plan

  variables {
    name                = "vnet-test-unit-001"
    resource_group_name = "rg-test-vnet"
    location            = "eastus2"
    address_space       = ["10.20.0.0/16", "10.30.0.0/16"]
    dns_servers         = ["10.20.0.4", "10.20.0.5"]
    tags = {
      Environment = "test"
    }
  }

  assert {
    condition     = azurerm_virtual_network.vnet.name == "vnet-test-unit-001"
    error_message = "VNet name did not match expected value"
  }

  assert {
    condition     = length(azurerm_virtual_network.vnet.address_space) == 2
    error_message = "Address space should contain two CIDRs"
  }

  assert {
    condition     = azurerm_virtual_network.vnet.resource_group_name == "rg-test-vnet"
    error_message = "Resource group name did not match"
  }
}
