#! /bin/bash

kubectl annotate svc/adservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/cartservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/checkoutservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/currencyservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/emailservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/frontend "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/paymentservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/productcatalogservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/recommendationservice "service.cilium.io/lb-l7=enabled" -n boutique
kubectl annotate svc/shippingservice "service.cilium.io/lb-l7=enabled" -n boutique