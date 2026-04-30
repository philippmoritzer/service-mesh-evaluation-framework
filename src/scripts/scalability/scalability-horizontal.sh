#!/bin/bash

echo "Horizontal scaling the boutique namespace"

NAME=$1
DURATION=$2
REPLICAS=$3
THREADS=$4
REQUESTS_PER_SECOND=$5
CURRENT_DIR=$6

echo "Experiment name: ${NAME}, Duration: ${DURATION} Replicas: ${REPLICAS}, Threads: ${THREADS}, REQUESTS_PER_SECOND: ${REQUESTS_PER_SECOND}"

#kubectl apply -f ${CURRENT_DIR}../../scalability/resource-quota-horizontal.yaml

DEPLOYMENTS=$(kubectl -n boutique get deployments -o jsonpath='{.items[*].metadata.name}')
for DEPLOYMENT in $DEPLOYMENTS; do
    if [ "$DEPLOYMENT" != "loadgenerator" ]; then    
        kubectl scale deployment/$DEPLOYMENT -n boutique --replicas=$REPLICAS
    fi 
done
REQUESTS_PER_MINUTE=$((REQUESTS_PER_SECOND * 60))
kubectl exec -it $(kubectl get pod -l app.kubernetes.io/instance=jmeter-server -n performance --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}') -n performance -- jmeter -n -t ../scripts/combined.jmx -Jthreads="${THREADS}" -Jrequests_per_minute="${REQUESTS_PER_MINUTE}" -Jduration="${DURATION}"

echo Finished running vertical scaling tests in ${DURATION}

${CURRENT_DIR}/scalability/teardown.sh ${CURRENT_DIR}