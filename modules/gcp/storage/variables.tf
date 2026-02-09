# GCP Storage Module - Input Variables

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "bucket_name" {
  description = "Name of the Cloud Storage bucket (must be globally unique)"
  type        = string
}

variable "location" {
  description = "Location for the bucket (region or multi-region)"
  type        = string
  default     = "US"
}

variable "storage_class" {
  description = "Storage class for the bucket"
  type        = string
  default     = "STANDARD"
}

variable "force_destroy" {
  description = "Allow bucket deletion even if it contains objects"
  type        = bool
  default     = false
}

variable "uniform_bucket_level_access" {
  description = "Enable uniform bucket-level access"
  type        = bool
  default     = true
}

variable "enable_versioning" {
  description = "Enable object versioning"
  type        = bool
  default     = true
}

variable "lifecycle_rules" {
  description = "List of lifecycle rules for the bucket"
  type = list(object({
    action_type                    = string
    action_storage_class           = optional(string)
    condition_age                  = optional(number)
    condition_with_state           = optional(string)
    condition_matches_storage_class = optional(list(string))
  }))
  default = []
}

variable "log_bucket" {
  description = "Bucket to store access logs"
  type        = string
  default     = null
}

variable "log_object_prefix" {
  description = "Prefix for log objects"
  type        = string
  default     = "logs/"
}

variable "viewers" {
  description = "List of members to grant viewer access (e.g., user:email, serviceAccount:email)"
  type        = list(string)
  default     = []
}

variable "admins" {
  description = "List of members to grant admin access"
  type        = list(string)
  default     = []
}
