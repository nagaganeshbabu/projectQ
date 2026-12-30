
resource "google_pubsub_subscription" "ingestion_debug" {
  project = var.project_id
  name    = "sub-pcb-ingestion-debug"
  topic   = google_pubsub_topic.ingestion.name
}

resource "google_cloud_run_v2_job" "intake" {
  project  = var.project_id
  name     = "job-pcb-intake-dev"
  location = var.region

  template {
    template {
      service_account = google_service_account.intake_job.email

      containers {
        image = "us-central1-docker.pkg.dev/${var.project_id}/pcb-repo/intake:v1"

        env {
          name  = "PROJECT_ID"
          value = var.project_id
        }

        env {
          name  = "TOPIC_ID"
          value = google_pubsub_topic.ingestion.name
        }
      }
    }
  }
}
