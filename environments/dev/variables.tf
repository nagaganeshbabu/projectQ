
variable "project_id" {
  type        = string
  description = "GCP project ID for dev"
}

variable "region" {
  type        = string
  description = "Default GCP region"
  default     = "us-central1"
}
