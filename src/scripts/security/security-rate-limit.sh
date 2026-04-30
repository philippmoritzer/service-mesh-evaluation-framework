#! /bin/bash

echo "Executing All Security experiments"

NAME=$1
DURATION=$2
MTLS=$3
POLICIES_ALLOW_RULE=$4
POLICIES_RESTRICT_RULE=$5
POLICIES_RATE_LIMIT=$6
RATE_LIMIT=$7
RATE_LIMIT_THREADS=$8
RATE_LIMIT_REQUESTS_PER_SECOND=$9
ACTIVE_MESH=${10}
CURRENT_DIR=${11}

echo "Running Experiment name: ${NAME}, duration: ${DURATION}, MTLS: ${MTLS}, POLICIES: Allow rule: ${POLICIES_ALLOW_RULE}, Restrict rule: ${POLICIES_RESTRICT_RULE}, Rate limit: ${POLICIES_RATE_LIMIT}"
echo ${CURRENT_DIR}
${CURRENT_DIR}/security/apply-security.sh ${MTLS} ${POLICIES_ALLOW_RULE} ${POLICIES_RESTRICT_RULE} ${POLICIES_RATE_LIMIT} ${ACTIVE_MESH} ${CURRENT_DIR} ${RATE_LIMIT}

REQUESTS_PER_MINUTE=$((RATE_LIMIT_REQUESTS_PER_SECOND * 60))
echo "THREADS: ${RATE_LIMIT_THREADS}"
echo "REQUESTS PER MINUTE: ${REQUESTS_PER_MINUTE}"
echo "DURATION: ${DURATION}"
kubectl exec -it $(kubectl get pod -l app.kubernetes.io/instance=jmeter-server -n performance --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}') -n performance -- jmeter -n -t ../scripts/combined.jmx -Jthreads="${RATE_LIMIT_THREADS}" -Jrequests_per_minute="${REQUESTS_PER_MINUTE}" -Jduration="${DURATION}"

echo "Finished in ${DURATION}"

${CURRENT_DIR}/security/teardown.sh ${ACTIVE_MESH} ${CURRENT_DIR}