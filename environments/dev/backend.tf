terraform {
  backend "gcs" {
    bucket = "project-24830a83-cb33-4dbd-b0a-tfstate"
    prefix = "sanmina-pcb/dev"
  }
}