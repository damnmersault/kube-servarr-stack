# configarr

A Helm chart for deploying [Configarr](https://configarr.de), a management tool for Servarr applications (Sonarr, Radarr, Lidarr, Whisparr, etc.) that automates configuration & housekeeping tasks.

## Overview

This chart installs Configarr as a CronJob (by default) with:

- Configurable container image  
- Optional CronJob schedule and history limits  
- PVCs for config, repos, custom formats, and templates  
- Secrets for upstream Servarr API keys  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Liveness/Readiness/Startup probes  
- Optionally a Job instead of CronJob via `.Values.cronjob`  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- A namespace for the release  
- A StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/configarr \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/configarr \
  --namespace <namespace> \
  -f values.yaml
```

## Uninstall

```bash
helm uninstall <release> --namespace <namespace>
```

## Example values.yaml

```yaml
image:
  tag: "v0.9.5"
cronjob:
  schedule: "0 2 * * *"
  concurrencyPolicy: "Forbid"
persistence:
  config:
    size: "500Mi"
    storageClass: "standard"
  repos:
    size: "1Gi"
  templates:
    size: "100Mi"
env:
  LOG_LEVEL: "info"
secrets:
  sonarrs:
    - existingSecret: "sonarr-apikey"
      apikey: "unused"
      name: "sonarr1"
  radarrs:
    - existingSecret: "radarr-apikey"
      apikey: "unused"
      name: "radarr1"
configarr:
  telemetry: true
  trashGuideUrl: "https://trasharr.docs"
  sonarrs:
    - name: "sonarr1"
      secret: "sonarr-apikey"
      base_url: "http://sonarr:8989"
      include: ["Movies"]
      quality_profiles: ["HD-720p"]
ingress:
  web:
    enabled: true
    hosts:
      - host: "configarr.example.com"
```

## Values

| Key                                              | Type     | Default                       | Description                                                      |
|--------------------------------------------------|----------|-------------------------------|------------------------------------------------------------------|
| image.registry                                   | string   | ghcr.io                       | Container image registry                                         |
| image.repository                                 | string   | raydak-labs/configarr        | Container image repository                                       |
| image.tag                                        | string   | ""                            | Image tag                                                        |
| image.sha                                        | string   | ""                            | Image digest                                                     |
| image.pullPolicy                                 | string   | IfNotPresent                  | Image pull policy                                                |
| imagePullSecrets                                 | array    | []                            | Image pull secrets                                               |
| nameOverride                                     | string   | ""                            | Override chart name                                              |
| fullnameOverride                                 | string   | ""                            | Override full resource names                                     |
| podAnnotations                                   | object   | {}                            | Pod-level annotations                                            |
| podLabels                                        | object   | {}                            | Pod-level labels                                                 |
| cronjob.schedule                                 | string   | ""                            | Cron schedule (e.g., \"0 * * * *\")                              |
| cronjob.concurrencyPolicy                        | string   | ""                            | CronJob concurrency policy (Allow, Forbid, Replace)             |
| cronjob.failedJobsHistoryLimit                   | integer  | 1                             | Failed job history limit                                         |
| cronjob.successfulJobsHistoryLimit               | integer  | 1                             | Successful job history limit                                     |
| persistence.config.existingClaim                 | string   | ""                            | Use existing PVC for config                                      |
| persistence.config.storageClass                  | string   | ""                            | PVC StorageClass                                                 |
| persistence.config.size                          | string   | ""                            | PVC size                                                         |
| persistence.config.annotations                   | object   | {}                            | PVC annotations                                                  |
| persistence.config.accessModes                   | array    | [ReadWriteOnce]               | PVC access modes                                                 |
| persistence.config.name                          | string   | ""                            | PVC name                                                         |
| persistence.config.volumeName                    | string   | ""                            | PVC volume name                                                  |
| persistence.repos (same fields as config)        | object   | {}                            | Optional PVC for TRaSH/Recyclarr repos                           |
| persistence.cfs (same fields as config)          | object   | {}                            | Optional PVC for custom format definitions                       |
| persistence.templates (same fields as config)     | object   | {}                            | Optional PVC for templates                                       |
| env                                              | object   | {}                            | Extra environment variables                                      |
| envFrom                                          | array    | []                            | Extra envFrom from secrets/configMaps                            |
| secrets.sonarrs (list)                           | array    | []                            | Sonarr API key secrets list                                      |
| secrets.radarrs (list)                           | array    | []                            | Radarr API key secrets list                                      |
| secrets.lidarrs (list)                           | array    | []                            | Lidarr API key secrets list                                      |
| secrets.whisparrs (list)                         | array    | []                            | Whisparr API key secrets list                                    |
| configarr.telemetry                              | boolean  | false                         | Telemetry opt-in                                                 |
| configarr.trashGuideUrl                          | string   | ""                            | URL to TRaSH guide                                               |
| configarr.recyclarrConfigUrl                     | string   | ""                            | URL to Recyclarr config                                          |
| configarr.trashRevision                          | string   | ""                            | TRaSH revision tag                                               |
| configarr.recyclarrRevision                      | string   | ""                            | Recyclarr revision tag                                           |
| configarr.custom_format_definitions              | array    | []                            | Custom format definitions                                        |
| configarr.sonarrs[].name                          | string   | —                             | Instance name                                                   |
| configarr.sonarrs[].secret                        | string   | —                             | Secret name for API key                                         |
| configarr.sonarrs[].base_url                      | string   | —                             | Sonarr URL                                                      |
| configarr.sonarrs[].include                       | array    | —                             | Include patterns                                                |
| configarr.sonarrs[].quality_definition            | array    | —                             | Quality definitions                                             |
| configarr.sonarrs[].media_naming                  | object   | —                             | Media naming options                                            |
| configarr.sonarrs[].quality_profiles               | array    | —                             | Quality profiles                                                |
| configarr.sonarrs[].renameQualityProfiles         | array    | —                             | Profiles to rename                                              |
| configarr.sonarrs[].cloneQualityProfiles          | array    | —                             | Profiles to clone                                               |
| configarr.sonarrs[].custom_formats                | array    | —                             | Custom formats                                                  |
| configarr.sonarrs[].delete_unmanaged_custom_formats | object  | —                             | Delete unmanaged custom formats settings                         |
| ... (other commented Sonarr keys)                | —        | —                             | See values.yaml comments                                        |
| configarr.radarrs, lidarrs, whisparrs            | array    | []                            | Same schema as Sonarr examples                                  |
| ingress.ingressClassName                         | string   | ""                            | IngressClassName                                                |
| ingress.hosts                                    | array    | []                            | Hostnames                                                       |
| ingress.tls                                      | array    | []                            | TLS settings                                                    |
| ingress.web.enabled                              | boolean  | true                          | Enable web ingress                                              |
| ingress.web.labels                               | object   | {}                            | Web ingress labels                                              |
| ingress.web.annotations                          | object   | {}                            | Web ingress annotations                                         |
| ingress.api.enabled                              | boolean  | false                         | Enable API ingress                                              |
| ingress.api.labels                               | object   | {}                            | API ingress labels                                              |
| ingress.api.annotations                          | object   | {}                            | API ingress annotations                                         |
| podSecurityContext.runAsUser                     | integer  | 1000                          | Run as user                                                     |
| podSecurityContext.runAsGroup                    | integer  | 1000                          | Run as group                                                    |
| podSecurityContext.fsGroup                       | integer  | 1000                          | FS group                                                        |
| podSecurityContext.fsGroupChangePolicy           | string   | OnRootMismatch                | FS group change policy                                          |
| securityContext.allowPrivilegeEscalation         | boolean  | false                         | Privilege escalation                                            |
| securityContext.capabilities.drop                | array    | [\"ALL\"]                     | Capabilities to drop                                            |
| securityContext.readOnlyRootFilesystem           | boolean  | true                          | Read-only root FS                                               |
| securityContext.runAsNonRoot                     | boolean  | true                          | Non-root enforcement                                            |
| securityContext.privileged                       | boolean  | false                         | Disable privileged                                             |
| securityContext.seccompProfile.type              | string   | RuntimeDefault                | Seccomp profile                                                |
| probes.livenessProbe                             | object   | {}                            | Liveness probe settings                                         |
| probes.readinessProbe                            | object   | {}                            | Readiness probe settings                                        |
| probes.startupProbe                              | null     | null                          | Startup probe settings                                          |
| resources                                        | object   | {}                            | Resource requests & limits                                      |
| serviceAccount.create                            | boolean  | true                          | Create ServiceAccount                                           |
| serviceAccount.automount                         | boolean  | true                          | Automount credentials                                           |
| serviceAccount.annotations                       | object   | {}                            | ServiceAccount annotations                                     |
| serviceAccount.name                              | string   | \"\"                           | ServiceAccount name                                             |
| networkPolicy.enabled                            | boolean  | false                         | Enable NetworkPolicy                                           |
| networkPolicy.ingress                            | array    | []                            | Ingress rules                                                  |
| networkPolicy.egress                             | array    | []                            | Egress rules                                                   |
| extraManifests                                   | array    | []                            | Additional manifests                                           |

## Links

- [Configarr Docs](https://configarr.de/docs/)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
