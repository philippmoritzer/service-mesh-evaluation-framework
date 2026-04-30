#! /bin/bash
kubectl wait -n observability --for=condition=available --timeout 60s deployment/grafana
kubectl port-forward svc/grafana -n observability 35173:80 &
kubectl port-forward -n kubeshark service/kubeshark-hub 8898:80 & \
kubectl port-forward -n kubeshark service/kubeshark-front 8899:80 &