
resource "google_artifact_registry_repository" "pcb_repo" {
  project       = var.project_id
  location      = var.region
  repository_id = "pcb-repo"
  description   = "Container images for Sanmina PCB Quotation AI Assistant"
  format        = "DOCKER"
}

resource "google_pubsub_topic" "ingestion_dlt" {
  project = var.project_id
  name    = "pcb-ingestion-dlt"
}

resource "google_pubsub_topic" "ingestion" {
  project = var.project_id
  name    = "pcb-ingestion-topic"
}

resource "google_pubsub_topic" "results" {
  project = var.project_id
  name    = "pcb-results-topic"
}