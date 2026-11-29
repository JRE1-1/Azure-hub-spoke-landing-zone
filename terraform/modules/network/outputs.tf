output "spoke_pe_subnet_id" {
  description = "ID of the subnet dedicated to Private Endpoints"
  value       = azurerm_subnet.spoke_pe.id
}

output "kv_private_dns_zone_id" {
  description = "ID of the Key Vault Private DNS Zone"
  value       = azurerm_private_dns_zone.kv_dns.id
}
