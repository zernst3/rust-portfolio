variable "project" {
  description = "Short project slug used in resource names."
  type        = string
  default     = "rust-portfolio"
}

variable "environment" {
  description = "Deployment environment slug (prod, staging, ...)."
  type        = string
  default     = "prod"
}

variable "resource_group_name" {
  description = "Resource group that holds ALL portfolio resources."
  type        = string
  default     = "MyPortfolioSite"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "eastus"
}

variable "container_image" {
  description = <<-EOT
    Image the Container App runs. Defaults to a public placeholder so the very
    first `terraform apply` succeeds before any image exists in ACR. The real
    image is pushed + set by the GitHub Actions deploy (az containerapp update);
    Terraform ignores image drift thereafter (see lifecycle in main.tf).
  EOT
  type        = string
  default     = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
}

variable "mailgun_api_key_secret_id" {
  description = "Versionless id of mailgun-api-key in the shared vault (shared-infra repo output mailgun_api_key_secret_id). The container always reads its latest version."
  type        = string
  default     = "https://kvsharedupp3t9.vault.azure.net/secrets/mailgun-api-key"
}

variable "mailgun_domain" {
  description = "Mailgun sending domain (e.g. mg.zachary-ernst.dev). Not secret; passed as a plain container env var."
  type        = string
}

variable "cpu" {
  description = "vCPU per replica (must pair with a valid memory value)."
  type        = number
  # 0.25 vCPU / 0.5 GiB: the site peaks near 94 MiB and under 1% of a vCPU
  # (Azure Monitor, 2026-12-09). Half the always-on cost of 0.5 / 1Gi.
  default = 0.25
}

variable "memory" {
  description = "Memory per replica (valid pair for the cpu value)."
  type        = string
  default     = "0.5Gi"
}
