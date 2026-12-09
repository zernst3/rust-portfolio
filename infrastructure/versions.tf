terraform {
  required_version = ">= 1.6"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  # Remote state is recommended so CI and your laptop share one state file.
  # Bootstrap a storage account once (see docs/DEPLOYMENT.md), then uncomment:
  #
  # backend "azurerm" {
  #   resource_group_name  = "rg-tfstate"
  #   storage_account_name = "sttfstate<unique>"
  #   container_name       = "tfstate"
  #   key                  = "rust-portfolio.tfstate"
  # }
}

provider "azurerm" {
  # Don't let Terraform bulk-register every supported resource provider on the
  # subscription. On a fresh/large subscription that bulk registration stalls and
  # throws "409 ConflictingConcurrentWrite", which looks like a hang. We register
  # only the providers we actually use, via az CLI (see docs/DEPLOYMENT.md).
  # Microsoft.Resources and Microsoft.Authorization are always registered.
  resource_provider_registrations = "none"
  features {
    key_vault {
      # Removing a secret from this config soft-deletes it (recoverable for
      # the vault's retention period) instead of purging it for good.
      purge_soft_deleted_secrets_on_destroy = false
    }
  }
}

provider "random" {}

data "azurerm_client_config" "current" {}
