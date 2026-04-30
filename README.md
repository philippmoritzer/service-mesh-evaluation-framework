# Service Mesh Evaluation Framework 

Master Thesis Project Sep 2023, full abstract: 

The goal of this research is to create a comprehensive framework capable of evaluating various
service mesh technologies, both sidecar-based and sidecarless, in terms of key factors such
as observability, performance, scalability, resilience, and security. The evaluation criteria
and attributes are defined and refined based on literature research and targeted experiments
conducted to assess each criteria separately. Tools are chosen to define experiments that
are structured in order to accurately reflect the behaviors of service mesh environments for
each attribute. The framework is applied to two distinct service mesh technologies, Istio
and cilium, in order to evaluate their effectiveness and make statements about them. While
the sidecarless service mesh, cilium, excels in performance and scalability, the sidecar-based
service mesh, Istio, stands out in resilience and security, based on the attributes defined. The
developed framework and established guidelines effectively evaluate the defined criteria and
provide the flexibility to extend their capabilities for evaluating additional service meshes or
modifying experiments to further refine the ones used.
# Project Setup Instructions

Follow the steps below to set up the project environment.
The environment must be bash-compliant. (WSL, MacOS, Unix-System)
Only tested on Linux Environments (Pop!_OS 22.04 LTS, Kernel: 6.2.6-76060206-generic)

## 1. Install Python 3.10.6

Download and install Python 3.10.6 from the official Python website.
https://www.python.org/downloads/release/python-3106/

### Verify Python installation
```bash
python --version
pip --version
```

## 2. Install Helmfile

To manage helm chart deployments, install helmfile (0.153.1). Follow the instructions on the Helmfile GitHub repository. https://github.com/helmfile/helmfile/releases

### Verify helmfile installation
```bash
helmfile version
```

## 3. Install Rancher Desktop (1.8.1, Kubernetes 1.26.5)
https://docs.rancherdesktop.io/getting-started/installation/
    Go to the Rancher Desktop releases page.
    Download the version that includes Kubernetes 1.26.5.
    Follow the installation instructions for your specific operating system.

###  Verify kubectl Functionality
After installing Rancher Desktop, ensure kubectl is working correctly.
```bash
kubectl version
```

## Setup Rancher Desktop Virtual Machine
Go to Settings -> Virtual Machine and adjust the resources for the virtual machine 
(Recommended min. 10GB RAM, 10 Cores). Restart Kubernetes afterwards

## 4. Install the smevalframework CLI
Make sure all bash scripts are executable recusively in the main directory. Execute 
following in the project root:

```bash
find . -type f -name "*.sh" -exec chmod +x {} \;
```

Go to the project root and execute the script :

```bash
chmod +x ./cli-scripts/build-install.sh
./cli-scripts/build-install.sh
```
When changing the project's configuration, the script has to be executed again. It then 
reinstalls the CLI. It has to be made sure that it is installed 
in $PATH.

### Verify CLI installation
```bash
smevalframework help
```

## 5. Configure the Framework
Use the configuration file general.yaml to setup the service mesh to be deployed. 
Alternatively it can be changed at runtime. Rebuild the CLI after making changes.

## 6. (Optional) configure Kubernetes for cilium
For Rancher Desktop that uses k3s, an override for cilium has to be done to the Rancher configuration.
Create an override.yaml file:

```yaml
env:
  # needed for cilium
  INSTALL_K3S_EXEC: '--flannel-backend=none --disable-network-policy'
provision:
  # needs root to mount
  - mode: system
    script: |
      #!/bin/sh
      set -e

      # needed for cilium
      mount bpffs -t bpf /sys/fs/bpf
      mount --make-shared /sys/fs/bpf

      mkdir -p /run/cilium/cgroupv2
      mount -t cgroup2 none /run/cilium/cgroupv2
      mount --make-shared /run/cilium/cgroupv2/
```
Copy to the destination:
```bash 
cp override.yaml ~/.local/share/rancher-desktop/lima/_config/override.yaml
```
Ref: https://docs.cilium.io/en/stable/installation/k8s-install-helm/ (Rancher Desktop)
Istio will not work after changing this, Kubernetes has to be reset (main window -> troubleshooting -> Factiory Reset)

## Deploy the Framework
To deploy the framework following command has to be executed:
```bash 
smevalframework deploy # or --mesh=cilium, --mesh=istio, --mesh=none
```

For the first startup, it might take a while for the framework to be usable, since the images have to be downloaded. (~10min, depending on network speed)

## (Optional) Upload new experiment configuration 
```bash 
smevalframework configure --input-file=<path-to-file> 
```

## (Optional) set to remote context 
The remote context can be specified in the general.yaml file. The CLI has to be rebuild.
Afterwards the context can be switched by using:
```bash 
smevalframework setcontext --env=remote # or --env=local
```

## Execute experiments
After waiting until the cluster is stabilized and all images are downloaded, experiments can be 
conducted:

```bash
smevalframework observability --all

smevalframework performance --all
smevalframework performance --pod-startup

smevalframework scalability --vertical
smevalframework scalability --horizontal
smevalframework scalability --pod-startup

smevalframework resilience --all
smevalframework resilience --circuit-breaker
smevalframework resilience --circuit-breaker-bulkhead-replica
smevalframework resilience --latency
smevalframework resilience --retry
smevalframework resilience --error-injection-partition
smevalframework resilience --error-injection-loss
smevalframework resilience --replica-fail-bulkhead
smevalframework resilience --pod-kill

smevalframework security --all
smevalframework security --authorization
smevalframework security --rate-limit
smevalframework security --audit-logging
```
It can only be guaranteed that these commands work while in the root directory of the project. It should work from anywhere, but it is mostly tested this way.

## Port-forward Grafana
To port forward Grafana, it can either be done through the command line (even though it is unstable for 
Rancher Desktop using k3s):

```bash 
kubectl port-forward svc/grafana -n observability 35173:80
```

The better way is to port-forward through the GUI for rancher desktop (Main-Window -> Port forwarding)
Grafana login: admin/admin

## (Optional) datadog functionality
Create free trial account or subscription: https://datadoghq.eu/

Create an API key and an Application API key

Insert the API key and application API key to ./performance/datadog/datadog-agent.yaml
Insert the API key to ./observability/tracing/opentelemetry-collector-datadog.yaml

## (Optional) kubeshark license
For the InfluxDB export a Kubeshark license has to be acquired, which is free at
this time. Download the CLI from kubeshark website (https://kubeshark.co/) and
execute:
```bash 
kubeshark pro
```
Follow the steps and paste the key into ./helmfile/values/kubeshark-values.yaml.gotmpl -> license