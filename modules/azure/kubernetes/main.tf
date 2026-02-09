# Azure AKS Module - Azure Kubernetes Service
# This module creates an AKS cluster with node pools

# AKS Cluster
resource "azurerm_kubernetes_cluster" "main" {
  name                = "${var.environment}-${var.cluster_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = "${var.environment}-${var.cluster_name}"
  kubernetes_version  = var.kubernetes_version

  # Default node pool (system)
  default_node_pool {
    name                = "system"
    node_count          = var.system_node_count
    vm_size             = var.system_node_vm_size
    os_disk_size_gb     = var.node_disk_size
    os_disk_type        = var.node_disk_type
    vnet_subnet_id      = var.subnet_id
    max_pods            = var.max_pods_per_node
    enable_auto_scaling = var.enable_auto_scaling
    min_count           = var.enable_auto_scaling ? var.node_min_count : null
    max_count           = var.enable_auto_scaling ? var.node_max_count : null

    node_labels = merge(
      { "nodepool" = "system" },
      var.node_labels
    )

    tags = {
      Environment = var.environment
    }
  }

  # Identity
  identity {
    type = "SystemAssigned"
  }

  # Network configuration
  network_profile {
    network_plugin    = var.network_plugin
    network_policy    = var.network_policy
    load_balancer_sku = var.load_balancer_sku
    service_cidr      = var.service_cidr
    dns_service_ip    = var.dns_service_ip
  }

  # RBAC and Azure AD integration
  dynamic "azure_active_directory_role_based_access_control" {
    for_each = var.enable_azure_rbac ? [1] : []
    content {
      managed                = true
      azure_rbac_enabled     = true
      admin_group_object_ids = var.admin_group_object_ids
    }
  }

  # Container Registry integration
  dynamic "oms_agent" {
    for_each = var.enable_oms_agent ? [1] : []
    content {
      log_analytics_workspace_id = var.log_analytics_workspace_id
    }
  }

  # Key Vault secrets provider
  dynamic "key_vault_secrets_provider" {
    for_each = var.enable_secret_store_csi_driver ? [1] : []
    content {
      secret_rotation_enabled = true
    }
  }

  # Auto-upgrade
  automatic_channel_upgrade = var.automatic_channel_upgrade

  # Maintenance window
  dynamic "maintenance_window" {
    for_each = var.maintenance_window != null ? [var.maintenance_window] : []
    content {
      allowed {
        day   = maintenance_window.value.day
        hours = maintenance_window.value.hours
      }
    }
  }

  tags = {
    Name        = "${var.environment}-${var.cluster_name}"
    Environment = var.environment
  }
}

# Additional User Node Pool (optional)
resource "azurerm_kubernetes_cluster_node_pool" "user" {
  count = var.create_user_node_pool ? 1 : 0

  name                  = "user"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.main.id
  vm_size               = var.user_node_vm_size
  node_count            = var.user_node_count
  os_disk_size_gb       = var.node_disk_size
  os_disk_type          = var.node_disk_type
  vnet_subnet_id        = var.subnet_id
  max_pods              = var.max_pods_per_node
  enable_auto_scaling   = var.enable_auto_scaling
  min_count             = var.enable_auto_scaling ? var.user_node_min_count : null
  max_count             = var.enable_auto_scaling ? var.user_node_max_count : null
  mode                  = "User"

  node_labels = merge(
    { "nodepool" = "user" },
    var.user_node_labels
  )

  node_taints = var.user_node_taints

  tags = {
    Environment = var.environment
  }
}

# Role assignment for ACR pull (if ACR ID provided)
resource "azurerm_role_assignment" "acr_pull" {
  count = var.acr_id != null ? 1 : 0

  principal_id                     = azurerm_kubernetes_cluster.main.kubelet_identity[0].object_id
  role_definition_name             = "AcrPull"
  scope                            = var.acr_id
  skip_service_principal_aad_check = true
}
