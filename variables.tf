variable "kubernetes_fleet_members" {
  description = <<EOT
Map of kubernetes_fleet_members, attributes below
Required:
    - kubernetes_cluster_id
    - kubernetes_fleet_id
    - name
Optional:
    - group
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    kubernetes_cluster_id = string
    kubernetes_fleet_id   = string
    name                  = string
    group                 = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

