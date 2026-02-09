# GCP Compute Module - Compute Engine Instances
# This module creates GCP Compute Engine VMs

resource "google_compute_instance" "main" {
  count        = var.instance_count
  name         = "${var.environment}-${var.instance_name}-${count.index + 1}"
  project      = var.project_id
  zone         = var.zones[count.index % length(var.zones)]
  machine_type = var.machine_type

  tags = concat(
    ["${var.environment}-ssh", "${var.environment}-http", "${var.environment}-https"],
    var.network_tags
  )

  boot_disk {
    initialize_params {
      image = var.boot_image
      size  = var.boot_disk_size
      type  = var.boot_disk_type
    }
  }

  network_interface {
    network    = var.vpc_name
    subnetwork = var.subnet_names[count.index % length(var.subnet_names)]

    dynamic "access_config" {
      for_each = var.assign_public_ip ? [1] : []
      content {
        // Ephemeral public IP
      }
    }
  }

  metadata = merge(
    var.metadata,
    var.ssh_public_key != null ? {
      ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
    } : {}
  )

  metadata_startup_script = var.startup_script

  service_account {
    email  = var.service_account_email
    scopes = var.service_account_scopes
  }

  labels = {
    environment = var.environment
    name        = "${var.environment}-${var.instance_name}-${count.index + 1}"
  }

  allow_stopping_for_update = true
}
