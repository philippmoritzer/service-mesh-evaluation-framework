#! /bin/bash

ACTIVE_MESH=$1
CURRENT_DIR=$2

#Resilience cleanup
kubectl delete -f ${CURRENT_DIR}../../resilience/${ACTIVE_MESH}/timeout.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/${ACTIVE_MESH}/retry.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/${ACTIVE_MESH}/bulkhead-circuitbreaker.yaml

#Experiment cleanup
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/availability-pod-kill.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/bulkhead-replica-kill.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/error-injection-cart.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/error-injection-email.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/latency-injection.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/retry-shipping.yaml
kubectl delete -f ${CURRENT_DIR}../../resilience/experiments/circuit-breaker-tripping.yaml

kubectl scale deployment loadgenerator --replicas=0 -n boutique

echo "Deleted all related resources"