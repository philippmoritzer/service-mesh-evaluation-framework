#! /bin/bash

NAME=$1
DURATION=$2
export LIMIT_CPU=$3
export LIMIT_MEMORY=$4
THREADS=$5
REQUESTS_PER_SECOND=$6
CURRENT_DIR=$7

echo "Experiment Name: ${NAME}, Duration: ${DURATION}, CPU: ${LIMIT_CPU}, Memory: ${LIMIT_MEMORY}, Threads: ${THREADS}, REQUESTS_PER_SECOND: ${REQUESTS_PER_SECOND}"

envsubst < ${CURRENT_DIR}../../scalability/resource-quota.yaml | kubectl apply -f -

REQUESTS_PER_MINUTE=$((REQUESTS_PER_SECOND * 60))
kubectl exec -it $(kubectl get pod -l app.kubernetes.io/instance=jmeter-server -n performance --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}') -n performance -- jmeter -n -t ../scripts/combined.jmx -Jthreads="${THREADS}" -Jrequests_per_minute="${REQUESTS_PER_MINUTE}" -Jduration="${DURATION}"

echo Finished running horizontal scaling tests in ${DURATION}

${CURRENT_DIR}/scalability/teardown.sh ${CURRENT_DIR}