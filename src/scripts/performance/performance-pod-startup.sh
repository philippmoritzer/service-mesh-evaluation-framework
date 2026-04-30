#! /bin/bash

NAME=$1
DURATION=$2
CURRENT_DIR=$3

echo Executing Performance - Pod startup

#Restart so image pull times are not considered
kubectl rollout restart deployment -n boutique

${CURRENT_DIR}util/progress-bar.sh ${DURATION}

echo Finished running performance test pod startup in ${DURATION}