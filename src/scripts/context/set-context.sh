#! /bin/bash

context=$1

echo $context

local_context="rancher-desktop"
remote_context="gke_stable-framing-390712_europe-west1-b_gke-smevalframework"

if [ "$context" == "local" ]; then
    kubectl config use-context $local_context
    echo "Switched to local context: $local_context"
elif [ "$context" == "remote" ]; then
    kubectl config use-context $remote_context
    echo "Switched to remote context: $remote_context"
else
    echo "Invalid choice. Please use 'local' or 'remote' as an argument."
fi