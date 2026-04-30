#!/bin/bash

echo "Executing CB Resilience experiments"

NAME=$1
CIRCUIT_BREAKER_BULKHEAD=$2
export CIRCUIT_BREAKER_BULKHEAD_EJECTION_TIME=$3
export CIRCUIT_BREAKER_BULKHEAD_TRIPPING_TIME=$4
export TRIPS_EVERY=$5
RETRY=$6
TIMEOUT=$7
CURRENT_DIR=$8
ACTIVE_MESH=$9
export DURATION=${10}
REPLICAS=${11}

${CURRENT_DIR}resilience/apply-resilience.sh ${CIRCUIT_BREAKER_BULKHEAD} ${RETRY} ${TIMEOUT} ${CURRENT_DIR} ${ACTIVE_MESH} ${CIRCUIT_BREAKER_BULKHEAD_EJECTION_TIME}

echo "Experiment name: ${NAME}, Circuit breaker/bulkhead: ${CIRCUIT_BREAKER_BULKHEAD}, Retry: ${RETRY}, Timeout: ${TIMEOUT} with Duration: ${DURATION}"
kubectl scale deployment loadgenerator --replicas=1 -n boutique

kubectl scale deployment paymentservice --replicas=${REPLICAS} -n boutique
envsubst < ${CURRENT_DIR}../../resilience/experiments/circuit-breaker-tripping.yaml | kubectl apply -f -

${CURRENT_DIR}util/progress-bar.sh ${DURATION}


${CURRENT_DIR}resilience/teardown.sh ${ACTIVE_MESH} ${CURRENT_DIR}