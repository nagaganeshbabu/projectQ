resource "google_storage_bucket" "pcb_packages" {
  project                     = var.project_id
  name                        = "${var.project_id}-pcb-packages-dev"
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true

  versioning {
    enabled = true
  }
}

resource "google_bigquery_dataset" "pcb_audit" {
  project                    = var.project_id
  dataset_id                 = "pcb_quotation_audit_dev"
  location                   = var.region
  delete_contents_on_destroy = true
}
