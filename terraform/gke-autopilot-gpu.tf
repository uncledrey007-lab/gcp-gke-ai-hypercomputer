resource "google_container_node_pool" "ai_inference_mig_pool" {
  name     = "gke-ai-mig-inference-pool"
  cluster  = google_container_cluster.primary.id
  location = var.region

  autoscaling {
    min_node_count  = 0
    max_node_count  = 10
    location_policy = "ANY"
  }

  node_config {
    machine_type = "a2-highgpu-1g"
    spot         = true

    guest_accelerator {
      type               = "nvidia-tesla-a100"
      count              = 1
      gpu_partition_size = "1g.5gb" # NVIDIA MIG partitioning (up to 7 isolated instances)
    }

    workload_metadata_config {
      mode = "GKE_METADATA"
    }

    oauth_scopes = [
      "https://https://googleapis.com"
    ]
  }
}
