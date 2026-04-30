#! /bin/bash

echo "Deploying environment via helmfile..."
current_dir=$1
mesh=$2
cd $current_dir/../../helmfile
helmfile sync
cd $current_dir/../scripts/deploy

echo "Waiting for post-deploy to finish"

./post-deploy.sh $current_dir $mesh


