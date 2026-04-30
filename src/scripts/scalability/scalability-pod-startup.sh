#! /bin/bash

NAME=$1
DURATION=$2
export LIMIT_CPU=$3
export LIMIT_MEMORY=$4
REPLICAS=$5
CURRENT_DIR=$6

echo "Experiment Name: ${NAME}, Duration: ${DURATION}, CPU: ${LIMIT_CPU}, Memory: ${LIMIT_MEMORY}, Replicas: ${REPLICAS}"


if [ $REPLICAS -gt 1  ]; then     
    DEPLOYMENTS=$(kubectl -n boutique get deployments -o jsonpath='{.items[*].metadata.name}')
    for DEPLOYMENT in $DEPLOYMENTS; do
        if [ "$DEPLOYMENT" != "loadgenerator" ]; then    
            kubectl scale deployment/$DEPLOYMENT -n boutique --replicas=$REPLICAS
        fi 
    done
else
    envsubst < ${CURRENT_DIR}../../scalability/resource-quota.yaml | kubectl apply -f -
    kubectl rollout restart deployment -n boutique    
fi 

${CURRENT_DIR}util/progress-bar.sh ${DURATION}
${CURRENT_DIR}/scalability/teardown.sh ${CURRENT_DIR}

echo Finished running performance test pod startup in ${DURATION}