# tautulli

A Helm chart for deploying [Tautulli](https://github.com/Tautulli/Tautulli), a monitoring and analytics tool for Plex Media Server.

## Overview

This chart installs Tautulli as a StatefulSet with:

- Configurable container image  
- PVC for configuration  
- Secret for Tautulli API key  
- Configuration of selected `tautulli` settings (http_host, http_root, http_proxy)  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Liveness, readiness, and startup probes  
- Optional Web & API Ingress  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- A namespace for the release  
- StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/tautulli \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/tautulli \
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
  tag: "v2.7.4"
persistence:
  config:
    size: "200Mi"
    storageClass: "standard"
secrets:
  tautulli:
    apikey: "my-tautulli-key"
    name: "tautulli-apikey-secret"
tautulli:
  http_host: "0.0.0.0"
  http_root: "/tautulli"
  http_proxy: ""
ingress:
  web:
    enabled: true
    hosts:
      - host: "tautulli.example.com"
```

## Values

| Key                               | Type     | Default | Description                                        |
|-----------------------------------|----------|---------|----------------------------------------------------|
| image.registry                    | string   | ghcr.io | Container image registry                           |
| image.repository                  | string   | home-operations/tautulli | Container image repository      |
| image.tag                         | string   | ""      | Image tag                                          |
| image.sha                         | string   | ""      | Image digest                                       |
| image.pullPolicy                  | string   | IfNotPresent | Image pull policy                             |
| imagePullSecrets                  | array    | []      | Image pull secrets                                 |
| nameOverride                      | string   | ""      | Override chart name                                |
| fullnameOverride                  | string   | ""      | Override full resource names                       |
| podAnnotations                    | object   | {}      | Pod annotations                                    |
| podLabels                         | object   | {}      | Pod labels                                         |
| persistence.config.existingClaim  | string   | ""      | Use existing PVC for config                        |
| persistence.config.storageClass   | string   | ""      | StorageClass                                       |
| persistence.config.size           | string   | ""      | Config PVC size                                    |
| persistence.config.accessModes    | array    | [ReadWriteOnce] | PVC access modes                            |
| persistence.config.name           | string   | ""      | Config PVC name                                    |
| persistence.config.volumeName     | string   | ""      | Config PVC volumeName                              |
| volumes                           | array    | []      | Additional volumes                                 |
| volumeMounts                      | array    | []      | Additional volumeMounts                            |
| env                               | object   | {}      | Extra environment variables                        |
| envFrom                           | array    | []      | envFrom                                            |
| secrets.tautulli.existingSecret   | string   | ""      | Existing API key secret                            |
| secrets.tautulli.apikey           | string   | ""      | Tautulli API key                                   |
| secrets.tautulli.name             | string   | ""      | Tautulli API key secret name                       |
| tautulli.http_host                | string   | ""      | HTTP server bind address                           |
| tautulli.http_root                | string   | ""      | HTTP root path                                     |
| tautulli.http_proxy               | string   | ""      | HTTP proxy URL                                     |
| ingress.ingressClassName          | string   | ""      | IngressClassName                                   |
| ingress.hosts                     | array    | []      | Ingress hosts                                      |
| ingress.tls                       | array    | []      | TLS settings                                       |
| ingress.web.enabled               | boolean  | true    | Enable web ingress                                 |
| ingress.web.labels                | object   | {}      | Web ingress labels                                 |
| ingress.web.annotations           | object   | {}      | Web ingress annotations                            |
| ingress.api.enabled               | boolean  | false   | Enable API ingress                                 |
| ingress.api.labels                | object   | {}      | API ingress labels                                 |
| ingress.api.annotations           | object   | {}      | API ingress annotations                            |
| podSecurityContext.runAsUser      | integer  | 1000    | runAsUser                                          |
| podSecurityContext.runAsGroup     | integer  | 1000    | runAsGroup                                         |
| podSecurityContext.fsGroup        | integer  | 1000    | fsGroup                                             |
| podSecurityContext.fsGroupChangePolicy | string | OnRootMismatch | fsGroupChangePolicy                        |
| securityContext.allowPrivilegeEscalation | boolean | false | Privilege escalation                        |
| securityContext.capabilities.drop | array    | [ALL]   | Capabilities to drop                               |
| securityContext.readOnlyRootFilesystem | boolean | true    | Read-only root filesystem                    |
| securityContext.runAsNonRoot      | boolean  | true    | Enforce non-root                                   |
| securityContext.privileged        | boolean  | false   | Disable privileged                                 |
| securityContext.seccompProfile.type | string | RuntimeDefault | Seccomp profile                      |
| probes.livenessProbe              | object   | {}      | Liveness probe configuration                       |
| probes.readinessProbe             | object   | {}      | Readiness probe configuration                      |
| probes.startupProbe               | null     | null    | Startup probe configuration                        |
| resources                         | object   | {}      | Resource requests & limits                         |
| serviceAccount.create             | boolean  | true    | Create ServiceAccount                              |
| serviceAccount.automount          | boolean  | true    | Automount ServiceAccount token                     |
| serviceAccount.annotations        | object   | {}      | ServiceAccount annotations                         |
| serviceAccount.name               | string   | ""      | ServiceAccount name                                |
| service.type                      | string   | ClusterIP| Service type                                      |
| service.port                      | integer  | 8181    | Service port                                       |
| service.labels                    | object   | {}      | Service labels                                     |
| networkPolicy.enabled             | boolean  | false   | Enable NetworkPolicy                               |
| networkPolicy.ingress             | array    | []      | NetworkPolicy ingress rules                        |
| networkPolicy.egress              | array    | []      | NetworkPolicy egress rules                         |
| nodeSelector                      | object   | {}      | Node selector                                      |
| tolerations                       | array    | []      | Pod tolerations                                    |
| affinity                          | object   | {}      | Pod affinity                                       |
| extraManifests                    | array    | []      | Additional manifests                               |

## Links

- [Tautulli GitHub](https://github.com/Tautulli/Tautulli)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
