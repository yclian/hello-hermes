terraform {
  required_version = ">= 1.5.0"

  backend "gcs" {
    bucket = "com-yclian-tools-terraform"
    prefix = "hello-hermes"
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 5.0.0, < 7.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

# GCP Pub/Sub Topic for Hermes events
resource "google_pubsub_topic" "hermes_events" {
  name = var.topic_name

  labels = {
    managed_by = "terraform"
    app        = "hermes"
  }
}

# GCP Pub/Sub Pull Subscription for Hermes agent gateway
resource "google_pubsub_subscription" "hermes_events_sub" {
  name  = var.subscription_name
  topic = google_pubsub_topic.hermes_events.id

  # 20 seconds acknowledgment deadline
  ack_deadline_seconds = var.ack_deadline_seconds

  # Retain unacknowledged messages for 7 days
  message_retention_duration = "604800s"

  # Expiration policy: Never expire due to inactivity
  expiration_policy {
    ttl = ""
  }

  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }

  labels = {
    managed_by = "terraform"
    app        = "hermes"
  }
}
