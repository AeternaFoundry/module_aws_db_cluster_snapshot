variable "db_cluster_snapshots" {
  description = <<EOT
Map of db_cluster_snapshots, attributes below
Required:
    - db_cluster_identifier
    - db_cluster_snapshot_identifier
Optional:
    - region
    - shared_accounts
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
EOT

  type = map(object({
    db_cluster_identifier          = string
    db_cluster_snapshot_identifier = string
    region                         = optional(string)
    shared_accounts                = optional(set(string))
    tags                           = optional(map(string))
    tags_all                       = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.db_cluster_snapshots : (
        (length(v.db_cluster_snapshot_identifier) >= 1 && length(v.db_cluster_snapshot_identifier) <= 63) && (can(regex("^[0-9a-z-]+$", v.db_cluster_snapshot_identifier))) && (can(regex("^[a-z]", v.db_cluster_snapshot_identifier))) && (!can(regex("--", v.db_cluster_snapshot_identifier))) && (!can(regex("-$", v.db_cluster_snapshot_identifier)))
      )
    ])
    error_message = "all of: must be between 1 and 63 characters; must contain only lowercase alphanumeric characters and hyphens; must begin with a lowercase letter; cannot contain two consecutive hyphens; cannot end with a hyphen"
  }
}

