#! /bin/bash

NAME=$1
THREADS=$2
REQUESTS_PER_SECOND=$3
DURATION=$4

echo "Executing JMeter experiment with experiment name: ${NAME}, threads: ${THREADS} requests per second: ${REQUESTS_PER_SECOND}, duration: ${DURATION}"

REQUESTS_PER_MINUTE=$((REQUESTS_PER_SECOND * 60))
kubectl exec -it $(kubectl get pod -l app.kubernetes.io/instance=jmeter-server -n performance --field-selector=status.phase=Running -o jsonpath='{.items[0].metadata.name}') -n performance -- jmeter -n -t ../scripts/combined.jmx -Jthreads="${THREADS}" -Jrequests_per_minute="${REQUESTS_PER_MINUTE}" -Jduration="${DURATION}"

echo Finished running performance tests in ${DURATION}