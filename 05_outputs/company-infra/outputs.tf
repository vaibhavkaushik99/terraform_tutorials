output "gke_num_nodes" {
  value = google_container_node_pool.spot_node_pool.node_count
  description = "GKE Node Pool Count"
}

output "cloud_nat_log_check" {
  value = google_compute_router_nat.nat.log_config[0]
  description = "CloudNAT Log Enable Status "
}

output "compute_vm_ip" {
  value = google_compute_instance.vm.network_interface[3] # network_ip
  description = "IP of the VM instance"
}