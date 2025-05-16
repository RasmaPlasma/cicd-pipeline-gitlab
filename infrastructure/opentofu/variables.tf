variable "prefix" {
  description = "The prefix for all resources"
  default     = "rm-infra3"
}

variable "location" {
  description = "The Azure region to deploy to"
  default     = "westeurope"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  default     = "infra3-project-rg"
}

variable "admin_username" {
  description = "Admin username for the VM"
  default     = "azureuser"
}

variable "domain_name" {
  description = "Domain name for the application"
}

variable "domain_name_prefix" {
  description = "Prefix for the Azure DNS label"
}

variable "duckdns_token" {
  description = "DuckDNS token"
  sensitive   = true
}

variable "ssh_public_key" {
  description = "SSH public key content"
  type        = string
  sensitive   = true
}

variable "arm_client_id" {
  description = "Azure Service Principal Client ID"
  type        = string
  sensitive   = true
}

variable "arm_subscription_id" {
  description = "Azure Subscription ID"
  type        = string
  sensitive   = true
}

variable "arm_tenant_id" {
  description = "Azure Tenant ID"
  type        = string
  sensitive   = true
}