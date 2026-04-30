#! /bin/bash

echo "Executing All Security experiments"

NAME=$1
DURATION=$2
MTLS=$3
POLICIES_ALLOW_RULE=$4
POLICIES_RESTRICT_RULE=$5
POLICIES_RATE_LIMIT=$6
ACTIVE_MESH=$7
CURRENT_DIR=$8
AUTH_ONLY=$9


echo "Running Experiment name: ${NAME}, duration: ${DURATION}, MTLS: ${MTLS}, POLICIES: Allow rule: ${POLICIES_ALLOW_RULE}, Restrict rule: ${POLICIES_RESTRICT_RULE}, Rate limit: ${POLICIES_RATE_LIMIT}"

${CURRENT_DIR}security/apply-security.sh ${MTLS} ${POLICIES_ALLOW_RULE} ${POLICIES_RESTRICT_RULE} ${POLICIES_RATE_LIMIT} ${ACTIVE_MESH} ${CURRENT_DIR} ${AUTH_ONLY}

kubectl scale deployment loadgenerator --replicas=1 -n boutique

${CURRENT_DIR}util/progress-bar.sh ${DURATION}

echo "Finished in ${DURATION}"

${CURRENT_DIR}security/teardown.sh ${ACTIVE_MESH} ${CURRENT_DIR}