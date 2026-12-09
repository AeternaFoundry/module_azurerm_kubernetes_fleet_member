resource "azurerm_kubernetes_fleet_member" "kubernetes_fleet_members" {
  for_each = var.kubernetes_fleet_members

  kubernetes_cluster_id = each.value.kubernetes_cluster_id
  kubernetes_fleet_id   = each.value.kubernetes_fleet_id
  name                  = each.value.name
  group                 = each.value.group

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

