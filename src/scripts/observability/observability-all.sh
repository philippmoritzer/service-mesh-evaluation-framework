#! /bin/bash

echo "Executing All Observability experiments"

NAME=$1
DURATION=$2
CURRENT_DIR=$3

echo "Running Experiment name: ${NAME}, duration: ${DURATION}"

kubectl scale deployment loadgenerator --replicas=1 -n boutique

${CURRENT_DIR}util/progress-bar.sh ${DURATION}

echo "Finished in ${DURATION}"

${CURRENT_DIR}observability/teardown.sh