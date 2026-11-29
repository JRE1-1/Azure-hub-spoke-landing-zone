variable "location" {
  description = "Azure region for security resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the target Resource Group"
  type        = string
}

variable "prefix" {
  description = "Naming prefix for security resources"
  type        = string
}

variable "tenant_id" {
  description = "Microsoft Entra ID (Azure AD) Tenant ID"
  type        = string
}

variable "private_endpoint_subnet_id" {
  description = "Subnet ID where the Key Vault Private Endpoint will be placed"
  type        = string
}

variable "private_dns_zone_id" {
  description = "Private DNS Zone ID for privatelink.vaultcore.azure.net"
  type        = string
}

variable "tags" {
  description = "Governance tags"
  type        = map(string)
  default     = {}
}
