# transmission

A Helm chart for deploying [Transmission](https://transmissionbt.com/), a lightweight BitTorrent client.

## Overview

This chart installs Transmission as a StatefulSet with:

- Configurable container image  
- PVCs for config and data  
- Secrets for RPC credentials and Cross-Seed API key  
- Transmission configuration via `transmission` block  
- Optional Cross-Seed webhook configuration via `crossSeed` block  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Probes (liveness, readiness, startup)  
- Optional Ingress  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- A namespace for the release  
- StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/transmission \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/transmission \
  --namespace <namespace> \
  -f values.yaml
```

## Uninstall

```bash
helm uninstall <release> --namespace <namespace>
```

## Example `values.yaml`

```yaml
image:
  tag: "3.00"
persistence:
  config:
    size: "100Mi"
    storageClass: "standard"
  data:
    size: "100Gi"
secrets:
  transmission:
    username: "user"
    password: "pass"
    name: "transmission-rpc-secret"
  crossSeed:
    apikey: "seed-key"
    name: "crossseed-secret"
transmission:
  download-dir: "/data/downloads"
  rpc-enabled: true
  rpc-port: 9091
ingress:
  enabled: true
  hosts:
    - host: "transmission.example.com"
```

## Values

| Key                                    | Type     | Default   | Description                                                   |
|----------------------------------------|----------|-----------|---------------------------------------------------------------|
| image.registry                         | string   | ghcr.io   | Container image registry                                      |
| image.repository                       | string   | home-operations/transmission | Container image repository                    |
| image.tag                              | string   | ""        | Image tag                                                     |
| image.sha                              | string   | ""        | Image digest                                                  |
| image.pullPolicy                       | string   | IfNotPresent | Image pull policy                                         |
| imagePullSecrets                       | array    | []        | Image pull secrets                                            |
| nameOverride                           | string   | ""        | Override chart name                                           |
| fullnameOverride                       | string   | ""        | Override full resource names                                  |
| podAnnotations                         | object   | {}        | Pod annotations                                               |
| podLabels                              | object   | {}        | Pod labels                                                    |
| persistence.config.existingClaim       | string   | ""        | Use existing PVC for config                                   |
| persistence.config.storageClass        | string   | ""        | StorageClass                                                  |
| persistence.config.size                | string   | ""        | Config PVC size                                               |
| persistence.config.accessModes         | array    | [ReadWriteOnce] | PVC access modes                                      |
| persistence.config.name                | string   | ""        | Config PVC name                                               |
| persistence.config.volumeName          | string   | ""        | Config PVC volumeName                                         |
| persistence.data.existingClaim         | string   | ""        | Use existing PVC for data                                     |
| persistence.data.storageClass          | string   | ""        | StorageClass                                                  |
| persistence.data.size                  | string   | ""        | Data PVC size                                                 |
| persistence.data.accessModes           | array    | [ReadWriteMany] | Data PVC access modes                                 |
| persistence.data.mountPath             | string   | ""        | Data PVC mountPath                                            |
| persistence.data.subPath               | string   | ""        | Data PVC subPath                                              |
| persistence.data.subDirs               | array    | []        | Subdirectories to create                                      |
| volumes                                | array    | []        | Additional volumes                                            |
| volumeMounts                           | array    | []        | Additional volumeMounts                                       |
| env                                    | object   | {}        | Extra environment variables                                   |
| envFrom                                | array    | []        | envFrom (configMap/secretRefs)                                |
| secrets.transmission.existingSecret    | string   | ""        | Existing RPC credentials secret                               |
| secrets.transmission.username          | string   | ""        | RPC username                                                  |
| secrets.transmission.password          | string   | ""        | RPC password                                                  |
| secrets.transmission.name              | string   | ""        | Secret name                                                   |
| secrets.crossSeed.existingSecret       | string   | ""        | Existing CrossSeed API key secret                             |
| secrets.crossSeed.apikey               | string   | ""        | Cross-Seed API key                                            |
| secrets.crossSeed.name                 | string   | ""        | Cross-Seed secret name                                        |
| transmission.download-dir              | string   | ""        | [commented] Download directory                                |
| transmission.rpc-enabled               | boolean  | true      | [commented] Enable RPC                                        |
| transmission.rpc-port                  | integer  | 9091      | [commented] RPC port                                          |
| transmission.rpc-authentication-required | boolean| false     | [commented] RPC auth required                                |
| transmission.rpc-url                   | string   | "/transmission/" | [commented] RPC URL                                      |
| transmission.rename-partial-files      | boolean  | false     | [commented] Rename partial files                              |
| transmission.seed-queue-size           | integer  | 10        | [commented] Seed queue size                                   |
| transmission.speed-limit-down          | integer  | 100       | [commented] Download speed limit                              |
| transmission.speed-limit-up            | integer  | 100       | [commented] Upload speed limit                                |
| ingress.ingressClassName               | string   | ""        | IngressClassName                                              |
| ingress.hosts                          | array    | []        | Ingress hosts                                                 |
| ingress.tls                            | array    | []        | TLS settings                                                  |
| ingress.labels                         | object   | {}        | Ingress labels                                                |
| ingress.annotations                    | object   | {}        | Ingress annotations                                           |
| podSecurityContext.runAsUser           | integer  | 1000      | runAsUser                                                     |
| podSecurityContext.runAsGroup          | integer  | 1000      | runAsGroup                                                    |
| podSecurityContext.fsGroup             | integer  | 1000      | fsGroup                                                       |
| podSecurityContext.fsGroupChangePolicy | string   | OnRootMismatch | fsGroupChangePolicy                                  |
| securityContext.allowPrivilegeEscalation | boolean | false    | Privilege escalation                                          |
| securityContext.capabilities.drop      | array    | [ALL]     | Capabilities to drop                                          |
| securityContext.readOnlyRootFilesystem | boolean  | true      | Read-only root filesystem                                     |
| securityContext.runAsNonRoot           | boolean  | true      | Enforce non-root                                              |
| securityContext.privileged             | boolean  | false     | Disable privileged                                            |
| securityContext.seccompProfile.type    | string   | RuntimeDefault | Seccomp profile                                       |
| probes.livenessProbe                   | object   | {}        | Liveness probe configuration                                  |
| probes.readinessProbe                  | object   | {}        | Readiness probe configuration                                 |
| probes.startupProbe                    | null     | null      | Startup probe configuration                                   |
| resources                              | object   | {}        | Resource requests & limits                                    |
| serviceAccount.create                  | boolean  | true      | Create ServiceAccount                                         |
| serviceAccount.automount               | boolean  | true      | Automount ServiceAccount token                                |
| serviceAccount.annotations             | object   | {}        | ServiceAccount annotations                                    |
| serviceAccount.name                    | string   | ""        | ServiceAccount name                                           |
| service.type                           | string   | ClusterIP | Service type                                                  |
| service.port                           | integer  | 9091      | Service port                                                  |
| service.labels                         | object   | {}        | Service labels                                                |
| networkPolicy.enabled                  | boolean  | false     | Enable NetworkPolicy                                          |
| networkPolicy.ingress                  | array    | []        | NetworkPolicy ingress rules                                   |
| networkPolicy.egress                   | array    | []        | NetworkPolicy egress rules                                    |
| nodeSelector                           | object   | {}        | Node selector                                                 |
| tolerations                            | array    | []        | Pod tolerations                                               |
| affinity                               | object   | {}        | Pod affinity                                                  |
| extraManifests                         | array    | []        | Additional manifests                                           |

## Links

- [Transmission Official Site](https://transmissionbt.com/)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
