# Setting up Remote Backend on GCS

## Task
So the devops team has a new addition and now more than one person will be working on the infra. We need to have a remote backend with state locking so that both the devops engineers can work seamlessly on the infra.

## Changes Done
Updated the `main.tf` file to have gcs as the backend. State locking is supported already in the config (no need to make additional changes for it).

Make sure the bucket: `company-terraform-state-bucket` already exists before initialising.

Initialise using: `terraform init -migrate-state`

## Note
Note that the state file is not included as it's safely stored on the GCS bucket when initialised.