# Modules
Let's say we have to implement the same setup for the Dev Environment (Project ID = sturdy-comfort-426417-n6)

## For the sake of simplicity
Let's keep one state-file on the remote backend instead of splitting it. This is just for the sake of simplicity and to use modules and understand their usage.

## Changes Done
We segregated the infra config between the folders:
1. dev/
2. testing/

And `modules/` folder contain the common config for the infra