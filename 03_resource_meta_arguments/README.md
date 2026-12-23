# Resource Meta-arguments

## Task
We know that cloudNAT requires cloudRouter to be setup as a dependency.
Also, we con't want the GKE cluster and node-pool to be never deleted.

## Changes Done
1. Added `depends_on` meta-argument in the cloudNAT config
2. Added `lifecycle { prevent_destroy = true }` in the GKE cluster & node pool config

## Notes
Check your notes for more resource meta-arguments