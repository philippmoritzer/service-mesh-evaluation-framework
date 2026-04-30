#! /bin/bash

current_dir=$1
mesh=$2
echo "Post deploy for ${mesh} mesh"

kubectl wait --namespace observability --for=condition=Available --timeout=300s deployment/opentelemetry-operator

if [ "$mesh" = "none" ]; then
kubectl apply -f $current_dir/../../observability/tracing/opentelemetry-collector-datadog.yaml
elif [ "$mesh" = "istio" ]; then 
kubectl apply -f $current_dir/../../observability/tracing/opentelemetry-collector-jaeger.yaml
elif [ "$mesh" = "cilium" ]; then 
kubectl apply -f $current_dir/../../observability/tracing/opentelemetry-collector-hubble.yaml
#kubectl apply -f $current_dir/../../observability/tracing/opentelemetry-collector-datadog.yaml
fi

# expose jaeger prometheus metrics
kubectl patch deployment jaeger -n observability --type='json' -p='[
  {
    "op": "add",
    "path": "/spec/template/spec/containers/0/ports/-",
    "value": {
      "name": "metrics",
      "containerPort": 14269,
      "protocol": "TCP"
    }
  }
]'

kubectl rollout restart deployment/kubeshark-hub
kubectl rollout restart deployment/kubeshark-front
# kubectl port-forward service/kubeshark-hub 8898:80 & \
# kubectl port-forward service/kubeshark-front 8899:80 &