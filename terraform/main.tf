data "azurerm_client_config" "current" {}

locals {
  common_tags = {
    Project     = "Azure-Hub-Spoke-Landing-Zone"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# 1. Resource Group principal
resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg"
  location = var.location
  tags     = local.common_tags
}

# 2. Llamada al Módulo de Red
module "network" {
  source              = "./modules/network"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  prefix              = var.prefix
  tags                = local.common_tags
}

# 3. Llamada al Módulo de Seguridad (conectado a la red anterior)
module "security" {
  source                     = "./modules/security"
  location                   = azurerm_resource_group.rg.location
  resource_group_name        = azurerm_resource_group.rg.name
  prefix                     = var.prefix
  tenant_id                  = data.azurerm_client_config.current.tenant_id
  private_endpoint_subnet_id = module.network.spoke_pe_subnet_id
  private_dns_zone_id        = module.network.kv_private_dns_zone_id
  tags                       = local.common_tags
}