#!/bin/bash
set -e

MUNGE_KEY=/etc/munge/munge.key

# Initialize munge key
if [ ! -e $MUNGE_KEY ] ; then
  echo "Generating missing munge key"
  chown munge: /etc/munge
  su -s /bin/sh -c "mungekey -c -k $MUNGE_KEY" munge
fi


# Start MUNGE
mkdir -p /run/munge
chown -R munge: /run/munge
#chmod -w /etc/munge -R

chmod 400 $MUNGE_KEY
chmod 700 /etc/munge
su -s /bin/sh -c "munged" munge

chown slurm: /var/spool/slurmctld

# give it a moment
sleep 1

echo "Starting slurm in container $HOSTNAME"

# Start appropriate Slurm daemon
if [ "$1" = "ctld" ] ; then
    echo "Staring control node"
    exec /usr/sbin/slurmctld -Dvvv
else
    echo "Starting regular"
    exec /usr/sbin/slurmd -Dvvv
fi