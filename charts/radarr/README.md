# radarr

A Helm chart for deploying [Radarr](https://wiki.servarr.com/en/radarr), an application for managing and automating movie downloads.

## Overview

This chart installs Radarr as a StatefulSet with:

- Configurable container image  
- PVCs for config and optional PVC for media data  
- Secrets for API key and PostgreSQL credentials  
- Environment-variable configuration via `radarr` block  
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
helm install <release> oci://ghcr.io/damnmersault/charts/radarr \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/radarr \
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
  tag: "v4.2.5"
persistence:
  config:
    size: "200Mi"
    storageClass: "standard"
  data:
    size: "50Gi"
secrets:
  radarr:
    apikey: "my-radarr-key"
    name: "radarr-apikey-secret"
  postgres:
    username: "radarr"
    password: "securePass!"
    name: "radarr-pg-secret"
radarr:
  server:
    UrlBase: ""
    Port: 7878
ingress:
  web:
    enabled: true
    hosts:
      - host: "radarr.example.com"
```

## Values

| Key                                    | Type     | Default         | Description                                         |
|----------------------------------------|----------|-----------------|-----------------------------------------------------|
| image.registry                         | string   | ghcr.io         | Container image registry                            |
| image.repository                       | string   | home-operations/radarr | Container image repository                    |
| image.tag                              | string   | ""              | Image tag                                           |
| image.sha                              | string   | ""              | Image digest                                        |
| image.pullPolicy                       | string   | IfNotPresent    | Image pull policy                                   |
| imagePullSecrets                       | array    | []              | Image pull secrets                                  |
| nameOverride                           | string   | ""              | Override chart name                                 |
| fullnameOverride                       | string   | ""              | Override full names                                 |
| podAnnotations                         | object   | {}              | Pod annotations                                     |
| podLabels                              | object   | {}              | Pod labels                                          |
| persistence.config.existingClaim       | string   | ""              | Use existing PVC for config                         |
| persistence.config.storageClass        | string   | ""              | StorageClass                                        |
| persistence.config.size                | string   | ""              | PVC size                                            |
| persistence.config.accessModes         | array    | [ReadWriteOnce] | PVC access modes                                    |
| persistence.config.name                | string   | ""              | PVC name                                            |
| persistence.config.volumeName          | string   | ""              | PVC volumeName                                      |
| persistence.data.existingClaim         | string   | ""              | Use existing PVC for data                           |
| persistence.data.storageClass          | string   | ""              | StorageClass                                        |
| persistence.data.size                  | string   | ""              | Data PVC size                                       |
| persistence.data.accessModes           | array    | [ReadWriteMany] | Data PVC access modes                               |
| persistence.data.mountPath             | string   | ""              | Mount path for data PVC                             |
| persistence.data.subPath               | string   | ""              | SubPath for data PVC                                |
| persistence.data.subDirs               | array    | []              | Subdirectories to create                            |
| volumes                                | array    | []              | Additional volumes                                  |
| volumeMounts                           | array    | []              | Additional volumeMounts                             |
| env                                    | object   | {}              | Extra environment variables                         |
| envFrom                                | array    | []              | envFrom                                             |
| secrets.radarr.existingSecret          | string   | ""              | Existing API key secret                             |
| secrets.radarr.apikey                  | string   | ""              | Radarr API key                                      |
| secrets.radarr.name                    | string   | ""              | Secret name                                         |
| secrets.postgres.existingSecret        | string   | ""              | Existing Postgres secret                            |
| secrets.postgres.username              | string   | ""              | Postgres username                                   |
| secrets.postgres.password              | string   | ""              | Postgres password                                   |
| secrets.postgres.name                  | string   | ""              | Postgres secret name                                |
| radarr.server.UrlBase                  | string   | ""              | [commented] URL base                                |
| radarr.server.Port                     | integer  | ""              | [commented] Server port                             |
| ingress.ingressClassName               | string   | ""              | IngressClassName                                    |
| ingress.hosts                          | array    | []              | Ingress hosts                                       |
| ingress.tls                            | array    | []              | TLS settings                                        |
| ingress.web.enabled                    | boolean  | true            | Enable web ingress                                  |
| ingress.web.labels                     | object   | {}              | Web ingress labels                                  |
| ingress.web.annotations                | object   | {}              | Web ingress annotations                             |
| ingress.api.enabled                    | boolean  | false           | Enable API ingress                                  |
| ingress.api.labels                     | object   | {}              | API ingress labels                                  |
| ingress.api.annotations                | object   | {}              | API ingress annotations                             |
| podSecurityContext.runAsUser           | integer  | 1000            | runAsUser                                           |
| podSecurityContext.runAsGroup          | integer  | 1000            | runAsGroup                                          |
| podSecurityContext.fsGroup             | integer  | 1000            | fsGroup                                              |
| podSecurityContext.fsGroupChangePolicy | string   | OnRootMismatch  | fsGroupChangePolicy                                  |
| securityContext.allowPrivilegeEscalation| boolean | false           | Privilege escalation                                |
| securityContext.capabilities.drop      | array    | [ALL]           | Capabilities to drop                                |
| securityContext.readOnlyRootFilesystem | boolean  | true            | Read-only root                                     |
| securityContext.runAsNonRoot           | boolean  | true            | Enforce non-root                                   |
| securityContext.privileged             | boolean  | false           | Disable privileged                                 |
| securityContext.seccompProfile.type    | string   | RuntimeDefault  | Seccomp profile                                    |
| probes.livenessProbe                   | object   | {}              | Liveness probe configuration                        |
| probes.readinessProbe                  | object   | {}              | Readiness probe configuration                       |
| probes.startupProbe                    | null     | null            | Startup probe configuration                         |
| resources                              | object   | {}              | Resource requests & limits                          |
| serviceAccount.create                  | boolean  | true            | Create ServiceAccount                               |
| serviceAccount.automount               | boolean  | true            | Automount ServiceAccount token                      |
| serviceAccount.annotations             | object   | {}              | ServiceAccount annotations                          |
| serviceAccount.name                    | string   | ""              | ServiceAccount name                                 |
| service.type                           | string   | ClusterIP       | Service type                                        |
| service.port                           | integer  | 7878            | Service port                                        |
| service.labels                         | object   | {}              | Service labels                                      |
| networkPolicy.enabled                  | boolean  | false           | Enable NetworkPolicy                                |
| networkPolicy.ingress                  | array    | []              | NetworkPolicy ingress rules                         |
| networkPolicy.egress                   | array    | []              | NetworkPolicy egress rules                          |
| nodeSelector                           | object   | {}              | Node selector                                       |
| tolerations                            | array    | []              | Pod tolerations                                     |
| affinity                               | object   | {}              | Pod affinity                                        |
| extraManifests                         | array    | []              | Additional manifests                                |

## Links

- [Radarr Wiki](https://wiki.servarr.com/en/radarr)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
