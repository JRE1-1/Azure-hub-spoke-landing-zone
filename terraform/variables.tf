variable "location" {
  description = "Primary Azure region (Frankfurt for DSGVO/GDPR compliance)"
  type        = string
  default     = "germanywestcentral"
}

variable "prefix" {
  description = "Naming prefix for all deployed resources"
  type        = string
  default     = "az-lz"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "prod"
}
