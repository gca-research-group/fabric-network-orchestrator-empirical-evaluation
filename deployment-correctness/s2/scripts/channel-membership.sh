#!/bin/bash

PEERS=( "peer0.org1.fno-s2.com" "peer1.org1.fno-s2.com"
        "peer0.org2.fno-s2.com" "peer1.org2.fno-s2.com"
        "peer0.org3.fno-s2.com" "peer1.org3.fno-s2.com"
        "peer0.org4.fno-s2.com" "peer1.org4.fno-s2.com"
        "peer0.org5.fno-s2.com" "peer1.org5.fno-s2.com")

for PEER in "${PEERS[@]}"; do
    echo "========== docker exec $PEER peer channel list =========="
    docker exec "$PEER" peer channel list
    echo
done 2>&1 | sed -E 's/\x1B\[[0-9;]*m//g' > channel-membership.txt