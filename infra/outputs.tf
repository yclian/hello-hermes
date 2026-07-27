output "project_id" {
  description = "GCP Project ID"
  value       = var.project_id
}

output "topic_id" {
  description = "The fully qualified ID of the Pub/Sub topic"
  value       = google_pubsub_topic.hermes_events.id
}

output "topic_name" {
  description = "The name of the Pub/Sub topic"
  value       = google_pubsub_topic.hermes_events.name
}

output "subscription_id" {
  description = "The fully qualified ID of the Pub/Sub subscription"
  value       = google_pubsub_subscription.hermes_events_sub.id
}

output "subscription_name" {
  description = "The name of the Pub/Sub subscription"
  value       = google_pubsub_subscription.hermes_events_sub.name
}

output "subscription_path" {
  description = "Subscription string format for Hermes config (projects/<proj>/subscriptions/<sub>)"
  value       = "projects/${var.project_id}/subscriptions/${google_pubsub_subscription.hermes_events_sub.name}"
}
