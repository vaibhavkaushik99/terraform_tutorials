output "compute_vm_ip" {
  value = google_compute_instance.vm.network_interface[3] # network_ip
  description = "IP of the VM instance"
}