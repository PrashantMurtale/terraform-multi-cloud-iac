# GCP Storage Module - Cloud Storage Bucket
# This module creates a GCP Cloud Storage bucket

resource "google_storage_bucket" "main" {
  name          = var.bucket_name
  project       = var.project_id
  location      = var.location
  storage_class = var.storage_class
  force_destroy = var.force_destroy

  uniform_bucket_level_access = var.uniform_bucket_level_access

  versioning {
    enabled = var.enable_versioning
  }

  dynamic "lifecycle_rule" {
    for_each = var.lifecycle_rules
    content {
      action {
        type          = lifecycle_rule.value.action_type
        storage_class = lifecycle_rule.value.action_storage_class
      }

      condition {
        age                   = lifecycle_rule.value.condition_age
        with_state            = lifecycle_rule.value.condition_with_state
        matches_storage_class = lifecycle_rule.value.condition_matches_storage_class
      }
    }
  }

  dynamic "logging" {
    for_each = var.log_bucket != null ? [1] : []
    content {
      log_bucket        = var.log_bucket
      log_object_prefix = var.log_object_prefix
    }
  }

  labels = {
    environment = var.environment
  }
}

# IAM binding for bucket access
resource "google_storage_bucket_iam_member" "viewers" {
  count  = length(var.viewers)
  bucket = google_storage_bucket.main.name
  role   = "roles/storage.objectViewer"
  member = var.viewers[count.index]
}

resource "google_storage_bucket_iam_member" "admins" {
  count  = length(var.admins)
  bucket = google_storage_bucket.main.name
  role   = "roles/storage.admin"
  member = var.admins[count.index]
}
