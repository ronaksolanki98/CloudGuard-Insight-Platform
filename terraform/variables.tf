variable "subscription_id" {
  type = string
}

variable "tenant_id" {
  type = string
}

variable "location" {
  type    = string
  default = "eastus2"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "resource_group_name" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "ssh_cidr" {
  type    = string
  default = "0.0.0.0/0"
}

variable "monitoring_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "admin_username" {
  type = string
}

variable "admin_ssh_public_key" {
  type = string
}

variable "backend_resource_group" {
  type = string
}

variable "backend_storage_account" {
  type = string
}

variable "backend_container" {
  type = string
}

variable "alert_webhook_url" {
  type = string
}

variable "default_tags" {
  type = map(string)
  default = {
    managed_by = "enterprise-automation"
    owner      = "platform-team"
    classification = "production"
  }
}
