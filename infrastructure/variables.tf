
variable "subscription_id" {
  type        = string
  description = "Azure subscription ID"
}

variable "location" {
  type    = string
  default = "italynorth"
}

variable "project" {
  type    = string
  default = "webapp"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "app_name_suffix" {
  type        = string
  description = "Unique suffix for globally unique Azure names"
}

variable "secrets" {
  description = "Secrets to store in Azure Key Vault"
  type        = map(string)
  default     = {}
}