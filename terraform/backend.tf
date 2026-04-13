terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = var.backend_resource_group
    storage_account_name = var.backend_storage_account
    container_name       = var.backend_container
    key                  = terraform.workspace == "default" ? format("infra-%s.tfstate", terraform.workspace) : format("infra-%s.tfstate", terraform.workspace)
  }
}
