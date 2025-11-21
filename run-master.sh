#!/bin/bash

set -o nounset
set -o errexit

VERSION=$(cat .version)

mkdir -p shared
mkdir -p slurm/munge
mkdir -p slurm/etc
mkdir -p slurm/spool
mkdir -p slurm/log

PREFIX=""
NAME=slurmctld

podman rm -f $NAME || true
podman run --name $NAME \
    --net slurm \
    -h $NAME \
    -it \
    --rm \
    -v $(pwd)/shared:/opt/shared \
    -v $(pwd)/slurm/etc:/etc/slurm \
    -v $(pwd)/slurm/spool:/var/spool/slurmctld \
    -v $(pwd)/slurm/log:/var/log/slurm \
    -v $(pwd)/slurm/munge:/etc/munge \
    ${PREFIX}slurm-master:$VERSION ctld

