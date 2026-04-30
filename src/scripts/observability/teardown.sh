#! /bin/bash

kubectl scale deployment loadgenerator --replicas=0 -n boutique
