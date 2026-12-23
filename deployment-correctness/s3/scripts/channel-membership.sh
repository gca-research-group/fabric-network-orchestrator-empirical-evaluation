#!/bin/bash

PEERS=("peer0.org1.fno-s3.com" "peer0.org2.fno-s3.com" "peer0.org3.fno-s3.com")

for PEER in "${PEERS[@]}"; do
    echo "========== docker exec $PEER peer channel list =========="
    docker exec "$PEER" peer channel list
    echo
done 2>&1 | sed -E 's/\x1B\[[0-9;]*m//g' > channel-membership.txt