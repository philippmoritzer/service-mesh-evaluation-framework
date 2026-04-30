#! /bin/bash

CIRCUIT_BREAKER_BULKHEAD=$1
RETRY=$2
TIMEOUT=$3
CURRENT_DIR=$4
ACTIVE_MESH=$5
export CIRCUIT_BREAKER_BULKHEAD_EJECTION_TIME=$6


echo "Appliying resilience to ${ACTIVE_MESH}, Circuit breaker/bulkhead: ${CIRCUIT_BREAKER_BULKHEAD}, Retry: ${RETRY}, Timeout: ${TIMEOUT}"

if [ "$TIMEOUT" = "True" ]; then
    kubectl apply -f ${CURRENT_DIR}../../resilience/${ACTIVE_MESH}/timeout.yaml
fi
if [ "$RETRY" = "True" ]; then
    kubectl apply -f ${CURRENT_DIR}../../resilience/${ACTIVE_MESH}/retry.yaml
fi
if [ "$CIRCUIT_BREAKER_BULKHEAD" = "True" ]; then
    envsubst < ${CURRENT_DIR}../../resilience/${ACTIVE_MESH}/bulkhead-circuitbreaker.yaml | kubectl apply -f -
fi

