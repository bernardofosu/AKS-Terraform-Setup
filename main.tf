# --------------------------
# Resource Group
# --------------------------
resource "azurerm_resource_group" "rg" {
  name     = "nakodtech-aks-rg"
  location = var.location
}

# --------------------------
# AKS Cluster
# --------------------------
resource "azurerm_kubernetes_cluster" "aks" {
  name                = "nakodtech-aks-cluster"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "nakodtech-aks-dns"

  kubernetes_version = var.kubernetes_version
  sku_tier           = "Standard"

  # --------------------------
  # Service Principal (required for AKS)
  # --------------------------
  service_principal {
    client_id     = var.service_principal_app_id
    client_secret = var.service_principal_client_secret
  }

  # --------------------------
  # Default Node Pool
  # --------------------------
  default_node_pool {
    name       = "system"
    vm_size    = var.node_vm_size
    node_count = var.node_count
    zones      = [1, 2, 3]
  }

  role_based_access_control_enabled = true
}
