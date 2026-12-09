variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region for GKE cluster"
  type        = string
  default     = "europe-north1"
}

variable "cluster_name" {
  description = "Name of the GKE AI Hypercomputer cluster"
  type        = string
  default     = "gke-ai-hypercomputer"
}
