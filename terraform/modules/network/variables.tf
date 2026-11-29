variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the target Resource Group"
  type        = string
}

variable "prefix" {
  description = "Naming prefix for all network resources"
  type        = string
}

variable "tags" {
  description = "Governance tags for cost and ownership tracking"
  type        = map(string)
  default     = {}
}
