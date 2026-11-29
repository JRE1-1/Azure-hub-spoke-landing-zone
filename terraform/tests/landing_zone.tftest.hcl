mock_provider "azurerm" {
  mock_data "azurerm_client_config" {
    defaults = {
      tenant_id = "00000000-0000-0000-0000-000000000000"
    }
  }
  mock_resource "azurerm_virtual_network" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/az-lz-rg/providers/Microsoft.Network/virtualNetworks/az-lz-vnet"
    }
  }
  mock_resource "azurerm_subnet" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/az-lz-rg/providers/Microsoft.Network/virtualNetworks/az-lz-vnet/subnets/az-lz-subnet"
    }
  }
  mock_resource "azurerm_network_security_group" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/az-lz-rg/providers/Microsoft.Network/networkSecurityGroups/az-lz-nsg"
    }
  }
  mock_resource "azurerm_private_dns_zone" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/az-lz-rg/providers/Microsoft.Network/privateDnsZones/privatelink.vaultcore.azure.net"
    }
  }
  mock_resource "azurerm_key_vault" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/az-lz-rg/providers/Microsoft.KeyVault/vaults/az-lz-kv-01"
    }
  }
}

run "verify_hub_spoke_and_security_plan" {
  command = apply

  assert {
    condition     = azurerm_resource_group.rg.location == "germanywestcentral"
    error_message = "Resource Group must be deployed in germanywestcentral for DSGVO compliance."
  }

  assert {
    condition     = azurerm_resource_group.rg.name == "az-lz-rg"
    error_message = "Resource Group name does not match az-lz-rg."
  }
}
