#!/bin/bash

echo "Executing Pod Kill Resilience experiments"

NAME=$1
CIRCUIT_BREAKER_BULKHEAD=$2
RETRY=$3
TIMEOUT=$4
CURRENT_DIR=$5
ACTIVE_MESH=$6
export DURATION=$7


${CURRENT_DIR}resilience/apply-resilience.sh ${CIRCUIT_BREAKER_BULKHEAD} ${RETRY} ${TIMEOUT} ${CURRENT_DIR} ${ACTIVE_MESH} 

echo "Experiment name: ${NAME}, Circuit breaker/bulkhead: ${CIRCUIT_BREAKER_BULKHEAD}, Retry: ${RETRY}, Timeout: ${TIMEOUT} with Duration: ${DURATION}"

kubectl scale deployment loadgenerator --replicas=1 -n boutique
echo "wait for loadgenerator deployment to stabilize"
sleep 15s

envsubst < ${CURRENT_DIR}../../resilience/experiments/availability-pod-kill.yaml | kubectl apply -f -


${CURRENT_DIR}util/progress-bar.sh ${DURATION}

echo "Finished in ${DURATION}"

${CURRENT_DIR}resilience/teardown.sh ${ACTIVE_MESH} ${CURRENT_DIR}
