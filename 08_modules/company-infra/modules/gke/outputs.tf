output "gke_num_nodes" {
  value = google_container_node_pool.spot_node_pool.node_count
  description = "GKE Node Pool Count"
}