#!/bin/bash

ACTIVE_MESH=$1
CURRENT_DIR=$2

kubectl delete -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/mtls-enable.yaml
kubectl delete -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/mtls-disable.yaml
kubectl delete -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/policy-allow-checkoutservice-cartservice.yaml
kubectl delete -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/policy-restrict-checkoutservice-emailservice.yaml
kubectl delete -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/policy-rate-limiting.yaml
kubectl scale deployment loadgenerator --replicas=0 -n boutique

echo "Deleted all related resources"