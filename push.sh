#!/bin/bash

set -o nounset
set -o errexit

VERSION=$(cat .version)
PREFIX=""

function pushImage() {
  podman push $NAME:$VERSION
  podman push $NAME:latest
}

pushImage ${PREFIX}slurm-master
pushImage ${PREFIX}slurm-node
