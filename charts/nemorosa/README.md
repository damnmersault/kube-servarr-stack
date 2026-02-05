# nemorosa

A Helm chart for deploying [Nemorosa](https://github.com/KyokoMiki/nemorosa), a music-torrent seeder that maintains and searches music torrents.

## Overview

This chart installs Nemorosa as a StatefulSet with:

- Configurable container image  
- PVCs for config, torrents, and data  
- Secrets for API key, downloader credentials, and target-site keys  
- Nemorosa configuration via `nemorosa` block  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Probes (liveness, readiness, startup)  
- Optional Ingress  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- Namespace for the release  
- StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/nemorosa \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/nemorosa \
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
  tag: "latest"
persistence:
  config:
    size: "200Mi"
    storageClass: "standard"
  torrents:
    size: "10Gi"
  data:
    size: "20Gi"
secrets:
  nemorosa:
    apikey: "my-nemo-key"
    name: "nemorosa-apikey"
  downloader:
    username: "transmission"
    password: "pass"
    name: "transmission-secret"
  targets:
    - existingSecret: "tracker-secret"
      name: "tracker1"
      server: "https://redacted.sh"
      api_key: ""
nemorosa:
  server:
    host: "0.0.0.0"
    port: 8256
    api_key: "secret"
  linking:
    enable_linking: true
    link_dirs: ["/data/links"]
    link_type: "hardlink"
  downloader:
    client: "transmission"
    scheme: "http"
    host: "transmission:9091"
    path: "/transmission/rpc"
    secret: "transmission-secret"
  target_site:
    - server: "https://redacted.sh"
      secret: "tracker1"
```

## Values

| Key                                    | Type     | Default       | Description                                                     |
|----------------------------------------|----------|---------------|-----------------------------------------------------------------|
| image.registry                         | string   | ghcr.io       | Container registry                                             |
| image.repository                       | string   | kyokomiki/nemorosa | Container repository                                    |
| image.tag                              | string   | ""            | Image tag                                                      |
| image.sha                              | string   | ""            | Image digest                                                   |
| image.pullPolicy                       | string   | IfNotPresent  | Pull policy                                                    |
| imagePullSecrets                       | array    | []            | Image pull secrets                                             |
| nameOverride                           | string   | ""            | Override chart name                                            |
| fullnameOverride                       | string   | ""            | Override full names                                            |
| podAnnotations                         | object   | {}            | Pod annotations                                                |
| podLabels                              | object   | {}            | Pod labels                                                     |
| persistence.config.existingClaim       | string   | ""            | Use existing PVC for config                                    |
| persistence.config.storageClass        | string   | ""            | StorageClass                                                   |
| persistence.config.size                | string   | ""            | Config PVC size                                                |
| persistence.config.accessModes         | array    | [ReadWriteOnce] | Access modes                                                |
| persistence.torrents.existingClaim     | string   | ""            | Existing PVC for torrents                                      |
| persistence.torrents.storageClass      | string   | ""            | StorageClass                                                   |
| persistence.torrents.size              | string   | ""            | Torrents PVC size                                              |
| persistence.data.existingClaim         | string   | ""            | Existing PVC for data                                          |
| persistence.data.storageClass          | string   | ""            | StorageClass                                                   |
| persistence.data.size                  | string   | ""            | Data PVC size                                                  |
| volumes                                | array    | []            | Additional volumes                                             |
| volumeMounts                           | array    | []            | Additional volumeMounts                                        |
| env                                    | object   | {}            | Environment variables                                          |
| envFrom                                | array    | []            | envFrom                                                        |
| secrets.nemorosa.existingSecret        | string   | ""            | Existing Nemorosa API key secret                               |
| secrets.nemorosa.apikey                | string   | ""            | Nemorosa API key                                               |
| secrets.nemorosa.name                  | string   | ""            | Secret name                                                    |
| secrets.downloader.existingSecret      | string   | ""            | Existing downloader secret                                     |
| secrets.downloader.username            | string   | ""            | Downloader username                                            |
| secrets.downloader.password            | string   | ""            | Downloader password                                            |
| secrets.downloader.name                | string   | ""            | Downloader secret name                                         |
| secrets.targets                        | array    | []            | Tracker API keys (commented examples)                          |
| nemorosa.global                        | object   | {}            | Global settings (commented examples)                           |
| nemorosa.linking                       | object   | {}            | Linking settings (commented examples)                          |
| nemorosa.server.host                   | string   | null          | Server host                                                    |
| nemorosa.server.port                   | integer  | null          | Server port                                                    |
| nemorosa.server.api_key                | string   | null          | API key                                                        |
| nemorosa.downloader                    | object   | {}            | Downloader settings (commented examples)                       |
| nemorosa.target_site                   | array    | []            | target_site credentials                                        |
| ingress.ingressClassName               | string   | ""            | IngressClassName                                               |
| ingress.hosts                          | array    | []            | Ingress hosts                                                  |
| ingress.tls                            | array    | []            | TLS settings                                                   |
| ingress.web.enabled                    | boolean  | true          | Enable web ingress                                             |
| ingress.web.labels                     | object   | {}            | Web ingress labels                                             |
| ingress.web.annotations                | object   | {}            | Web ingress annotations                                        |
| ingress.api.enabled                    | boolean  | false         | Enable API ingress                                             |
| ingress.api.labels                     | object   | {}            | API ingress labels                                             |
| ingress.api.annotations                | object   | {}            | API ingress annotations                                        |
| podSecurityContext.runAsUser           | integer  | 1000          | runAsUser                                                      |
| podSecurityContext.runAsGroup          | integer  | 1000          | runAsGroup                                                     |
| podSecurityContext.fsGroup             | integer  | 1000          | fsGroup                                                        |
| podSecurityContext.fsGroupChangePolicy | string   | OnRootMismatch| fsGroupChangePolicy                                            |
| securityContext.allowPrivilegeEscalation| boolean | false         | Privilege escalation                                           |
| securityContext.capabilities.drop      | array    | [ALL]         | Capabilities to drop                                           |
| securityContext.readOnlyRootFilesystem | boolean  | true          | Read-only root                                                 |
| securityContext.runAsNonRoot           | boolean  | true          | Enforce non-root                                               |
| securityContext.privileged             | boolean  | false         | Disable privileged                                             |
| securityContext.seccompProfile.type    | string   | RuntimeDefault| Seccomp profile                                                |
| probes.livenessProbe                   | object   | {}            | Liveness probe configuration                                   |
| probes.readinessProbe                  | object   | {}            | Readiness probe configuration                                  |
| probes.startupProbe                    | null     | null           | Startup probe configuration                                   |
| resources                              | object   | {}            | Resource requests & limits                                     |
| serviceAccount.create                  | boolean  | true          | Create ServiceAccount                                          |
| serviceAccount.automount               | boolean  | true          | Automount ServiceAccount token                                 |
| serviceAccount.annotations             | object   | {}            | ServiceAccount annotations                                     |
| serviceAccount.name                    | string   | ""            | ServiceAccount name                                            |
| service.type                           | string   | ClusterIP     | Service type                                                   |
| service.port                           | integer  | 8256          | Service port                                                   |
| service.labels                         | object   | {}            | Service labels                                                 |
| networkPolicy.enabled                  | boolean  | false         | Enable NetworkPolicy                                           |
| networkPolicy.ingress                  | array    | []            | NetworkPolicy ingress rules                                    |
| networkPolicy.egress                   | array    | []            | NetworkPolicy egress rules                                     |
| nodeSelector                           | object   | {}            | Node selector                                                  |
| tolerations                            | array    | []            | Pod tolerations                                                |
| affinity                               | object   | {}            | Pod affinity                                                   |
| extraManifests                         | array    | []            | Additional manifests                                           |

## Links

- [Nemorosa Wiki](https://github.com/KyokoMiki/nemorosa/wiki/Configuration)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
