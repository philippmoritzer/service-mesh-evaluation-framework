#! /bin/bash

CURRENT_DIR=$1
kubectl delete -f ${CURRENT_DIR}../../scalability/resource-quota.yaml
kubectl delete -f ${CURRENT_DIR}../../scalability/resource-quota-horizontal.yaml

DEPLOYMENTS=$(kubectl -n boutique get deployments -o jsonpath='{.items[*].metadata.name}')
for DEPLOYMENT in $DEPLOYMENTS; do
    if [ "$DEPLOYMENT" != "loadgenerator" ]; then    
        kubectl scale deployment/$DEPLOYMENT -n boutique --replicas=1
    fi 
done