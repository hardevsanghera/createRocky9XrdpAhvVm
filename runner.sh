#!/usr/bin/env bash

# This helper script makes it easier to run the main deployment script by listing all the parameters to change
echo "*** Certificate checking is bypassed (--insecure)."

 ./create-rocky9-xrdp-vm.sh \
   --insecure \
   --pc-host 10.10.10.10 \
   --pc-port 9440 \
   --pc-username admin \
   --prism-api-version 4.3 \
   --vm-name myRockyWs \
   --pc-ca-cert "" \
   --inventory-tsv-file PC-inv.tsv \
   --cluster-name cluster1 \
   --image-name "Rocky9.ansible.qcow2" \
   --storage-container-name default \
   --subnet-name sn-cluster1 \
   --userid1 rocky \
   --userid2 rockyadmin \
   --userid1-pw 'pAssw0rd!' \
   --userid2-pw 'pAssw0rd!' \
   --userid1-sshkey-file k.pub \
   --userid2-sshkey-file k.pub \
   --ssh-private-key-file k.key \
   --vm-disk-size-gb 50 \
   --vm-memory-size-gb 12 \
   --vm-vcpus 2