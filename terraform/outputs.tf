output "resource_group_name" {
  description = "Deployed Resource Group name"
  value       = azurerm_resource_group.rg.name
}

output "key_vault_id" {
  description = "Private Key Vault ID"
  value       = module.security.key_vault_id
}

output "managed_identity_client_id" {
  description = "Client ID for passwordless application authentication"
  value       = module.security.managed_identity_client_id
}