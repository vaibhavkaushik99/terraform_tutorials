output "cloud_nat_log_check" {
  value = google_compute_router_nat.nat.log_config[0]
  description = "CloudNAT Log Enable Status "
}