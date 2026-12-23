# Splitting State File

## Task
Our current `main.tf` has become quite big already. Let's try to split that for different infra components like:
1. GKE - Cluster & Node Pool
2. Networking - CloudRouter & CloudNAT
3. Storage - GCS
4. Compute - VM

## Problem Arises
A problem will arise in configuring the backend as currently all the infra components are using one backend for the state. We will have to split that as well.

## Changes Done
Split the infra configs into separate folders and different state files in the GCS remote backend - Check `backend.tf` for the same.