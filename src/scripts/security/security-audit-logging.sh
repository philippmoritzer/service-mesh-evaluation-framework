#! /bin/bash

echo "Executing Audit Logging Security experiments"

NAME=$1
DURATION=$2
MTLS=$3
POLICIES_ALLOW_RULE=$4
POLICIES_RESTRICT_RULE=$5
POLICIES_RATE_LIMIT=$6
AUDIT_LOGGING=$7
ACTIVE_MESH=$8
CURRENT_DIR=$9

echo "Running Experiment name: ${NAME}, duration: ${DURATION}, MTLS: ${MTLS}, POLICIES: Allow rule: ${POLICIES_ALLOW_RULE}, Restrict rule: ${POLICIES_RESTRICT_RULE}, Rate limit: ${POLICIES_RATE_LIMIT}"

#enable audit logging
kubectl patch -n kube-system configmap cilium-config --type merge --patch '{"data":{"policy-audit-mode":"true"}}'
kubectl -n kube-system rollout restart ds/cilium
kubectl -n kube-system rollout status ds/cilium

${CURRENT_DIR}security/apply-security.sh ${MTLS} ${POLICIES_ALLOW_RULE} ${POLICIES_RESTRICT_RULE} ${POLICIES_RATE_LIMIT} ${ACTIVE_MESH} ${CURRENT_DIR}

kubectl scale deployment loadgenerator --replicas=1 -n boutique

${CURRENT_DIR}util/progress-bar.sh ${DURATION}

echo "Finished in ${DURATION}"

${CURRENT_DIR}security/teardown.sh ${ACTIVE_MESH} ${CURRENT_DIR}