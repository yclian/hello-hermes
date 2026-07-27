variable "project_id" {
  description = "The GCP project ID to deploy resources into."
  type        = string
  default     = "com-yclian-tools"
}

variable "region" {
  description = "The GCP region for regional resources."
  type        = string
  default     = "us-central1"
}

variable "topic_name" {
  description = "The name of the Pub/Sub topic for Hermes events."
  type        = string
  default     = "hermes-events"
}

variable "subscription_name" {
  description = "The name of the Pub/Sub pull subscription for Hermes agent."
  type        = string
  default     = "hermes-events-sub"
}

variable "ack_deadline_seconds" {
  description = "The maximum time in seconds allowed for a subscriber to acknowledge a message."
  type        = number
  default     = 20
}
