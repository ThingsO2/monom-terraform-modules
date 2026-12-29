variable "project" {
  type = string
}

variable "region" {
  type = string
}

variable "network_id" {
  type = string
}

variable "network_name" {
  type = string
}

variable "network_prefix_length" {
  type    = number
  default = 24
}

variable "database_instance_name" {
  type = string
}

variable "database_version" {
  type = string
}

variable "database_tier" {
  type    = string
  default = "db-f1-micro"
}

variable "edition" {
  type        = string
  default     = null
  description = "Cloud SQL edition: ENTERPRISE or ENTERPRISE_PLUS (requires google provider >= 5)"
  validation {
    condition     = var.edition == null || contains(["ENTERPRISE", "ENTERPRISE_PLUS"], coalesce(var.edition, "x"))
    error_message = "Invalid edition. Expected ENTERPRISE or ENTERPRISE_PLUS."
  }
}

variable "sql_database_name" {
  type = string
}

variable "disk_type" {
  type    = string
  default = "PD_SSD"
}

variable "ipv4_enabled" {
  type        = bool
  default     = true # backwards compatible: current behaviour since v2.4.0
  description = "Assign a public IPv4 address to the instance"
}

variable "ssl_mode" {
  type        = string
  default     = null # unset: provider/API default, no diff for existing instances
  description = "ALLOW_UNENCRYPTED_AND_ENCRYPTED | ENCRYPTED_ONLY | TRUSTED_CLIENT_CERTIFICATE_REQUIRED (requires google provider >= 5)"
  validation {
    condition     = var.ssl_mode == null || contains(["ALLOW_UNENCRYPTED_AND_ENCRYPTED", "ENCRYPTED_ONLY", "TRUSTED_CLIENT_CERTIFICATE_REQUIRED"], coalesce(var.ssl_mode, "x"))
    error_message = "Invalid ssl_mode."
  }
}

variable "enable_backup" {
  type    = bool
  default = false
}

variable "point_in_time_recovery_enabled" {
  type        = bool
  default     = null # PostgreSQL / SQL Server only
  description = "Enable point-in-time recovery (PostgreSQL)"
}

variable "deletion_protection" {
  type    = bool
  default = true
}

variable "alert_policies" {
  type = list(object({
    display_name = string
    conditions = list(object({
      display_name     = string
      metric_type      = string # https://cloud.google.com/sql/docs/mysql/admin-api/metrics
      duration         = string
      threshold_value  = string
      alignment_period = string
    }))
  }))
  default  = []
  nullable = false
}

variable "authorized_networks" {
  type = list(object({
    net_name = string
    ip       = string
  }))
  default  = []
  nullable = false
}
