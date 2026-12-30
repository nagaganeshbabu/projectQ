resource "google_service_account" "intake_job" {
  project      = var.project_id
  account_id   = "sa-pcb-intake-dev"
  display_name = "PCB Intake Job Service Account (dev)"
}

resource "google_pubsub_topic_iam_member" "intake_publisher" {
  project = var.project_id
  topic   = google_pubsub_topic.ingestion.name
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_service_account.intake_job.email}"
}

resource "google_storage_bucket_iam_member" "intake_packages_object_admin" {
  bucket = google_storage_bucket.pcb_packages.name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${google_service_account.intake_job.email}"
}

resource "google_bigquery_dataset_iam_member" "intake_audit_editor" {
  project    = var.project_id
  dataset_id = google_bigquery_dataset.pcb_audit.dataset_id
  role       = "roles/bigquery.dataEditor"
  member     = "serviceAccount:${google_service_account.intake_job.email}"
}
