#! /bin/bash

MTLS=$1
POLICIES_ALLOW_RULE=$2
POLICIES_RESTRICT_RULE=$3
POLICIES_RATE_LIMIT=$4
ACTIVE_MESH=$5
CURRENT_DIR=$6
export LIMIT=$7
AUTH_ONLY=$8

echo "Appliying security measures to ${ACTIVE_MESH}, mTLS: ${MTLS}, policies: ${POLICIES}"

### Mesh specific security appliances
if [ "$ACTIVE_MESH" = "cilium" ] && [ "$AUTH_ONLY" = "False" ]; then
    kubectl create secret tls tls-secret --key=${CURRENT_DIR}/../../security/cilium/_wildcard.cilium.encryption-key.pem --cert=${CURRENT_DIR}/../../security/cilium/_wildcard.cilium.encryption.pem
    kubectl apply -f ${CURRENT_DIR}/../../security/cilium/tls-ingress.yaml
fi

### general security appliances
if [ "$MTLS" = "True" ]; then
    kubectl apply -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/mtls-enable.yaml
else
    kubectl apply -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/mtls-disable.yaml
fi

if [ "$POLICIES_ALLOW_RULE" = "True" ]; then
    kubectl apply -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/policy-allow-checkoutservice-cartservice.yaml
fi

if [ "$POLICIES_RESTRICT_RULE" = "True" ]; then
    kubectl apply -f ${CURRENT_DIR}/../../security/${ACTIVE_MESH}/policy-restrict-checkoutservice-emailservice.yaml
fi

if [ "$POLICIES_RATE_LIMIT" = "True" ]; then
    envsubst < ${CURRENT_DIR}../../security/${ACTIVE_MESH}/policy-rate-limiting.yaml | kubectl apply -f -
fi

