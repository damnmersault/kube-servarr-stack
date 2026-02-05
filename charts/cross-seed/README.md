# cross-seed

A Helm chart for deploying [Cross-Seed](https://www.cross-seed.org), a service that automates reseeding torrents across multiple trackers (Prowlarr/Sonarr/Radarr clients).

## Overview

This chart installs Cross-Seed as a StatefulSet with:

- Configurable container image  
- PVCs for config, torrents, and data  
- Secrets for API keys (CrossSeed, Torznab, Sonarr, Radarr, Torrents)  
- Configurable Cross-Seed settings via `crossSeed` block  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Liveness, readiness, and startup probes  
- Optional Ingress  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- A namespace for the release  
- A StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/cross-seed \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/cross-seed \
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
  tag: "v6.0.1"
persistence:
  config:
    size: "200Mi"
    storageClass: "standard"
  torrents:
    size: "5Gi"
  data:
    size: "10Gi"
secrets:
  crossSeed:
    apikey: "my-crossseed-key"
    name: "crossseed-secret"
  torznabs:
    - existingSecret: "prowlarr-secret"
      apikey: ""
      name: "prowlarr-apikey"
crossSeed:
  torznab:
    - url: "http://prowlarr:9696/1/api"
      secret: "prowlarr-apikey"
  sonarr:
    - url: "http://sonarr:8989"
      secret: "sonarr-apikey"
  radarr:
    - url: "http://radarr:7878"
      secret: "radarr-apikey"
  notificationWebhookUrls:
    - "https://hooks.example.com/notify"
  torrentClients:
    - client: "transmission"
      scheme: "http"
      host: "transmission:9091"
      path: "/transmission/rpc"
      secret: "transmission-secret"
ingress:
  enabled: true
  hosts:
    - host: "crossseed.example.com"
```

## Values

| Key                                   | Type     | Default      | Description                                            |
|---------------------------------------|----------|--------------|--------------------------------------------------------|
| image.registry                        | string   | ghcr.io      | Image registry                                        |
| image.repository                      | string   | cross-seed/cross-seed | Image repository                               |
| image.tag                             | string   | ""           | Image tag                                             |
| image.sha                             | string   | ""           | Image digest                                          |
| image.pullPolicy                      | string   | IfNotPresent | Image pull policy                                     |
| imagePullSecrets                      | array    | []           | Image pull secrets                                    |
| nameOverride                          | string   | ""           | Override chart name                                   |
| fullnameOverride                      | string   | ""           | Override full names                                   |
| podAnnotations                        | object   | {}           | Pod annotations                                       |
| podLabels                             | object   | {}           | Pod labels                                            |
| persistence.config.existingClaim      | string   | ""           | Use existing PVC for config                           |
| persistence.config.storageClass       | string   | ""           | StorageClass                                          |
| persistence.config.size               | string   | 1Gi          | Config PVC size (default 1Gi)                         |
| persistence.config.annotations        | object   | {}           | PVC annotations                                       |
| persistence.config.accessModes        | array    | [ReadWriteOnce] | PVC accessModes                                  |
| persistence.config.name               | string   | ""           | PVC name                                              |
| persistence.config.volumeName         | string   | ""           | PVC volumeName                                        |
| persistence.torrents.existingClaim    | string   | ""           | Torrents PVC existingClaim                            |
| persistence.torrents.storageClass     | string   | ""           | Torrents PVC StorageClass                             |
| persistence.torrents.size             | string   | ""           | Torrents PVC size                                     |
| persistence.torrents.accessModes      | array    | [ReadWriteMany] | Torrents PVC accessModes                          |
| persistence.torrents.subPath          | string   | ""           | Torrents PVC subPath                                  |
| persistence.data.existingClaim        | string   | ""           | Data PVC existingClaim                                |
| persistence.data.storageClass         | string   | ""           | Data PVC StorageClass                                 |
| persistence.data.size                 | string   | ""           | Data PVC size                                         |
| persistence.data.accessModes          | array    | [ReadWriteMany] | Data PVC accessModes                              |
| persistence.data.mountPath            | string   | ""           | Data PVC mountPath                                    |
| persistence.data.subPath              | string   | ""           | Data PVC subPath                                      |
| persistence.data.subDirs              | array    | []           | Subdirs to create                                     |
| volumes                               | array    | []           | Additional volumes                                    |
| volumeMounts                          | array    | []           | Additional volumeMounts                               |
| env                                   | object   | {}           | Environment variables                                 |
| envFrom                               | array    | []           | envFrom (configMap/secretRefs)                        |
| secrets.crossSeed.existingSecret      | string   | ""           | Existing CrossSeed API key secret                     |
| secrets.crossSeed.apikey              | string   | ""           | CrossSeed API key                                     |
| secrets.crossSeed.name                | string   | ""           | Secret name                                           |
| secrets.torznabs                      | array    | []           | Torznab API key secrets list (commented examples)     |
| secrets.sonarrs                       | array    | []           | Sonarr API key secrets list (commented examples)      |
| secrets.radarrs                       | array    | []           | Radarr API key secrets list (commented examples)      |
| secrets.torrents                      | array    | []           | Torrent client credentials (commented examples)       |
| crossSeed.torznab                     | array    | []           | List of torznab endpoints                             |
| crossSeed.sonarr                      | array    | []           | List of Sonarr endpoints                              |
| crossSeed.radarr                      | array    | []           | List of Radarr endpoints                              |
| crossSeed.notificationWebhookUrls     | array    | []           | Webhook URLs                                          |
| crossSeed.torrentClients              | array    | []           | Torrent client configs                                |
| crossSeed.dataDirs                    | array    | []           | Data directories for matching                          |
| crossSeed.linkDirs                    | array    | []           | Directories for links                                 |
| #crossSeed.linkType                   | string   | hardlink    | [commented] link type                                 |
| #crossSeed.matchMode                  | string   | flexible    | [commented] matching algorithm                        |
| #crossSeed.blockList                  | array    | []           | [commented] block list                                |
| ingress.enabled                       | boolean  | false        | Enable Ingress                                        |
| ingress.ingressClassName              | string   | ""           | IngressClassName                                      |
| ingress.hosts                         | array    | []           | Ingress hosts                                         |
| ingress.tls                           | array    | []           | TLS settings                                          |
| ingress.labels                        | object   | {}           | Ingress labels                                        |
| ingress.annotations                   | object   | {}           | Ingress annotations                                   |
| podSecurityContext.runAsUser          | integer  | 1000         | runAsUser                                             |
| podSecurityContext.runAsGroup         | integer  | 1000         | runAsGroup                                            |
| podSecurityContext.fsGroup            | integer  | 1000         | fsGroup                                               |
| podSecurityContext.fsGroupChangePolicy| string   | OnRootMismatch| fsGroupChangePolicy                                  |
| securityContext.allowPrivilegeEscalation| boolean | false        | Allow privilege escalation                            |
| securityContext.capabilities.drop     | array    | [ALL]        | Capabilities to drop                                  |
| securityContext.readOnlyRootFilesystem| boolean  | true         | Read-only root                                       |
| securityContext.runAsNonRoot          | boolean  | true         | Run as non-root                                      |
| securityContext.privileged            | boolean  | false        | Disable privileged                                   |
| securityContext.seccompProfile.type   | string   | RuntimeDefault| Seccomp profile                                      |
| probes.livenessProbe                  | object   | {}           | Liveness probe configuration                         |
| probes.readinessProbe                 | object   | {}           | Readiness probe configuration                        |
| probes.startupProbe                   | null     | null         | Startup probe configuration                          |
| resources                             | object   | {}           | Resource requests & limits                           |
| serviceAccount.create                 | boolean  | true         | Create ServiceAccount                                |
| serviceAccount.automount              | boolean  | true         | Automount credentials                                |
| serviceAccount.annotations            | object   | {}           | ServiceAccount annotations                           |
| serviceAccount.name                   | string   | ""           | ServiceAccount name                                  |
| service.type                          | string   | ClusterIP    | Service type                                         |
| service.port                          | integer  | 2468         | Service port                                         |
| service.labels                        | object   | {}           | Service labels                                       |
| networkPolicy.enabled                 | boolean  | false        | Enable NetworkPolicy                                 |
| networkPolicy.ingress                 | array    | []           | NetworkPolicy ingress rules                          |
| networkPolicy.egress                  | array    | []           | NetworkPolicy egress rules                           |
| nodeSelector                          | object   | {}           | Node selector                                        |
| tolerations                           | array    | []           | Pod tolerations                                      |
| affinity                              | object   | {}           | Pod affinity                                         |
| extraManifests                        | array    | []           | Additional manifests                                 |

## Links

- [Cross-Seed Docs](https://www.cross-seed.org/docs/)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
