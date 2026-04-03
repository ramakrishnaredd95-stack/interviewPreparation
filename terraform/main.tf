data "azurerm_resource_group" "flipkartrg" {
  name = var.resource_group_name
}

resource "azurerm_kubernetes_cluster" "flipkartaks1" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = data.azurerm_resource_group.flipkartrg.name
  dns_prefix          = var.dns_prefix
  default_node_pool {
    name       = "system"
    node_count = var.node_count
    vm_size    = var.vm_size
  }
  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = var.acr_id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.flipkartaks1.kubelet_identity[0].object_id

}

