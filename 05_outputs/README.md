# Outputs

## Task
Let's say I want some crucial information to be displayed after terraform creates the infrastructure.

I want:
1. Number of nodes in the node-pool
2. Check the value of logs enabled for the CloudNAT
3. Ephemeral IP of the VM

## Changes Done
Added `outputs.tf` to record the necessary outputs

The Values will be shown in the end after a successful Terraform Apply

## Output
The output will look like something this:

"Apply complete! Resources: 1 added, 0 changed, 0 destroyed."
Outputs:
gke_num_nodes = 1
cloud_nat_log_check = true
compute_vm_ip = "<Some-IP>"

We can also retrieve the output later with: `terraform output`

Or, for specific: `terraform output gke_num_nodes`