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
