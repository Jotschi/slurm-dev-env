#!/bin/bash

set -o nounset
set -o errexit

VERSION=$(cat .version)
PREFIX=""

# MASTER
podman build -f Containerfile.master -t ${PREFIX}slurm-master:$VERSION . 

# NODE
podman build -f Containerfile.node -t ${PREFIX}slurm-node:$VERSION . 
