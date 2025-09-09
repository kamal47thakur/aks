resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.aks_name
  location            = var.location
  resource_group_name = var.rg_name
  dns_prefix          = "my-kaks1-dns"
  kubernetes_version  = var.kubernetes_version

  default_node_pool {
    name                = "agentpool"
    node_count          = 2
    vm_size             = "Standard_D2pls_v5"
    os_disk_size_gb     = 128
    enable_auto_scaling = false
    min_count           = 1
    max_count           = 2
    zones               = ["1", "2", "3"]
    orchestrator_version = var.node_pool_version

    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity {
    type = "SystemAssigned"
  }

  oidc_issuer_enabled       = true
  workload_identity_enabled = true

  key_vault_secrets_provider {
    secret_rotation_enabled  = false
    secret_rotation_interval = "2m"
  }
}
