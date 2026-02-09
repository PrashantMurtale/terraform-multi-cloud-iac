# GCP GKE Module - Google Kubernetes Engine
# This module creates a GKE cluster with node pools

# GKE Cluster
resource "google_container_cluster" "main" {
  name     = "${var.environment}-${var.cluster_name}"
  project  = var.project_id
  location = var.regional ? var.region : var.zones[0]

  # We can't create a cluster with no node pool, but we want to use
  # separately managed node pools. So we create the smallest possible
  # default node pool and immediately delete it.
  remove_default_node_pool = true
  initial_node_count       = 1

  # Kubernetes version
  min_master_version = var.kubernetes_version

  # Network configuration
  network    = var.vpc_name
  subnetwork = var.subnet_name

  # Private cluster configuration
  dynamic "private_cluster_config" {
    for_each = var.enable_private_nodes ? [1] : []
    content {
      enable_private_nodes    = true
      enable_private_endpoint = var.enable_private_endpoint
      master_ipv4_cidr_block  = var.master_ipv4_cidr_block
    }
  }

  # Master authorized networks
  dynamic "master_authorized_networks_config" {
    for_each = length(var.master_authorized_networks) > 0 ? [1] : []
    content {
      dynamic "cidr_blocks" {
        for_each = var.master_authorized_networks
        content {
          cidr_block   = cidr_blocks.value.cidr_block
          display_name = cidr_blocks.value.display_name
        }
      }
    }
  }

  # IP allocation policy for VPC-native cluster
  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_range_name
    services_secondary_range_name = var.services_range_name
  }

  # Workload Identity
  dynamic "workload_identity_config" {
    for_each = var.enable_workload_identity ? [1] : []
    content {
      workload_pool = "${var.project_id}.svc.id.goog"
    }
  }

  # Release channel
  release_channel {
    channel = var.release_channel
  }

  # Addons
  addons_config {
    http_load_balancing {
      disabled = !var.enable_http_load_balancing
    }

    horizontal_pod_autoscaling {
      disabled = !var.enable_horizontal_pod_autoscaling
    }

    network_policy_config {
      disabled = !var.enable_network_policy
    }

    gce_persistent_disk_csi_driver_config {
      enabled = var.enable_gce_pd_csi_driver
    }
  }

  # Network policy
  dynamic "network_policy" {
    for_each = var.enable_network_policy ? [1] : []
    content {
      enabled  = true
      provider = "CALICO"
    }
  }

  # Maintenance window
  dynamic "maintenance_policy" {
    for_each = var.maintenance_start_time != null ? [1] : []
    content {
      daily_maintenance_window {
        start_time = var.maintenance_start_time
      }
    }
  }

  # Logging and monitoring
  logging_config {
    enable_components = var.logging_components
  }

  monitoring_config {
    enable_components = var.monitoring_components
  }

  # Deletion protection
  deletion_protection = var.deletion_protection

  resource_labels = {
    environment = var.environment
    cluster     = var.cluster_name
  }
}

# Primary Node Pool
resource "google_container_node_pool" "primary" {
  name     = "${var.environment}-${var.cluster_name}-primary"
  project  = var.project_id
  location = var.regional ? var.region : var.zones[0]
  cluster  = google_container_cluster.main.name

  node_count = var.enable_autoscaling ? null : var.node_count

  # Autoscaling
  dynamic "autoscaling" {
    for_each = var.enable_autoscaling ? [1] : []
    content {
      min_node_count = var.node_min_count
      max_node_count = var.node_max_count
    }
  }

  # Node management
  management {
    auto_repair  = true
    auto_upgrade = true
  }

  # Node configuration
  node_config {
    machine_type = var.machine_type
    disk_size_gb = var.disk_size_gb
    disk_type    = var.disk_type
    image_type   = var.image_type

    # Google recommends custom service accounts with minimal permissions
    service_account = var.service_account_email
    oauth_scopes    = var.oauth_scopes

    # Workload Identity
    dynamic "workload_metadata_config" {
      for_each = var.enable_workload_identity ? [1] : []
      content {
        mode = "GKE_METADATA"
      }
    }

    # Shielded instance config
    shielded_instance_config {
      enable_secure_boot          = var.enable_secure_boot
      enable_integrity_monitoring = true
    }

    labels = merge(
      { "nodepool" = "primary" },
      var.node_labels
    )

    tags = var.node_tags

    metadata = {
      disable-legacy-endpoints = "true"
    }
  }

  # Upgrade settings
  upgrade_settings {
    max_surge       = 1
    max_unavailable = 0
  }
}

# Secondary Node Pool (optional, for specialized workloads)
resource "google_container_node_pool" "secondary" {
  count = var.create_secondary_node_pool ? 1 : 0

  name     = "${var.environment}-${var.cluster_name}-secondary"
  project  = var.project_id
  location = var.regional ? var.region : var.zones[0]
  cluster  = google_container_cluster.main.name

  node_count = var.enable_autoscaling ? null : var.secondary_node_count

  dynamic "autoscaling" {
    for_each = var.enable_autoscaling ? [1] : []
    content {
      min_node_count = var.secondary_node_min_count
      max_node_count = var.secondary_node_max_count
    }
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  node_config {
    machine_type = var.secondary_machine_type
    disk_size_gb = var.disk_size_gb
    disk_type    = var.disk_type
    image_type   = var.image_type

    service_account = var.service_account_email
    oauth_scopes    = var.oauth_scopes

    dynamic "workload_metadata_config" {
      for_each = var.enable_workload_identity ? [1] : []
      content {
        mode = "GKE_METADATA"
      }
    }

    labels = merge(
      { "nodepool" = "secondary" },
      var.secondary_node_labels
    )

    dynamic "taint" {
      for_each = var.secondary_node_taints
      content {
        key    = taint.value.key
        value  = taint.value.value
        effect = taint.value.effect
      }
    }

    tags = var.node_tags
  }
}
