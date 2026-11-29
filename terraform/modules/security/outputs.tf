output "key_vault_id" {
  description = "ID of the hardened Azure Key Vault"
  value       = azurerm_key_vault.main.id
}

output "managed_identity_client_id" {
  description = "Client ID of the User-Assigned Managed Identity"
  value       = azurerm_user_assigned_identity.app_identity.client_id
}
