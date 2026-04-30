#!/bin/bash

echo "Executing Retry Resilience experiments"

NAME=$1
CIRCUIT_BREAKER_BULKHEAD=$2
RETRY=$3
TIMEOUT=$4
export LOSS=$5
CURRENT_DIR=$6
ACTIVE_MESH=$7
export DURATION=$8


${CURRENT_DIR}resilience/apply-resilience.sh ${CIRCUIT_BREAKER_BULKHEAD} ${RETRY} ${TIMEOUT} ${CURRENT_DIR} ${ACTIVE_MESH} 
kubectl scale deployment loadgenerator --replicas=1 -n boutique
echo "Waiting for loadgenerator to stabilize"
sleep 15s
echo "Experiment name: ${NAME}, Circuit breaker/bulkhead: ${CIRCUIT_BREAKER_BULKHEAD}, Retry: ${RETRY}, Timeout: ${TIMEOUT} with Duration: ${DURATION}"
envsubst < ${CURRENT_DIR}../../resilience/experiments/retry-shipping.yaml | kubectl apply -f -


${CURRENT_DIR}util/progress-bar.sh ${DURATION}

echo "Finished in ${DURATION}"

${CURRENT_DIR}resilience/teardown.sh ${ACTIVE_MESH} ${CURRENT_DIR}