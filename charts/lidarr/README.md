# lidarr

A Helm chart for deploying [Lidarr](https://wiki.servarr.com/en/lidarr), an application that organizes and manages music libraries.

## Overview

This chart installs Lidarr as a StatefulSet with:

- Configurable container image  
- PVC for configuration and optional PVC for music data  
- Secrets for API key and PostgreSQL credentials  
- Environment-variable configuration via `lidarr` block  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Liveness, readiness, and startup probes  
- Optional web & API Ingress  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- Namespace for the release  
- StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/lidarr \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/lidarr \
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
  tag: "v1.0.2"
persistence:
  config:
    size: "200Mi"
    storageClass: "standard"
  data:
    size: "20Gi"
secrets:
  lidarr:
    apikey: "my-lidarr-key"
    name: "lidarr-apikey-secret"
  postgres:
    username: "lidarr"
    password: "securePass!"
    name: "lidarr-pg-secret"
lidarr:
  app:
    InstanceName: "MyLidarr"
  log:
    Level: "info"
  server:
    UrlBase: ""
    Port: 8686
ingress:
  web:
    enabled: true
    hosts:
      - host: "lidarr.example.com"
```

## Values

| Key                                    | Type     | Default         | Description                                               |
|----------------------------------------|----------|-----------------|-----------------------------------------------------------|
| image.registry                         | string   | ghcr.io         | Image registry                                            |
| image.repository                       | string   | home-operations/lidarr | Image repository                               |
| image.tag                              | string   | ""              | Image tag                                                 |
| image.sha                              | string   | ""              | Image digest                                              |
| image.pullPolicy                       | string   | IfNotPresent    | Image pull policy                                         |
| imagePullSecrets                       | array    | []              | Image pull secrets                                        |
| nameOverride                           | string   | ""              | Override chart name                                       |
| fullnameOverride                       | string   | ""              | Override full resource names                              |
| podAnnotations                         | object   | {}              | Pod annotations                                           |
| podLabels                              | object   | {}              | Pod labels                                                |
| persistence.config.existingClaim       | string   | ""              | Use existing PVC for config                               |
| persistence.config.storageClass        | string   | ""              | StorageClass                                              |
| persistence.config.size                | string   | ""              | PVC size                                                  |
| persistence.config.annotations         | object   | {}              | PVC annotations                                           |
| persistence.config.accessModes         | array    | [ReadWriteOnce] | PVC access modes                                          |
| persistence.config.name                | string   | ""              | PVC name                                                  |
| persistence.config.volumeName          | string   | ""              | PVC volumeName                                            |
| persistence.data.existingClaim         | string   | ""              | Use existing PVC for data                                 |
| persistence.data.storageClass          | string   | ""              | StorageClass                                              |
| persistence.data.size                  | string   | ""              | Data PVC size                                             |
| persistence.data.annotations           | object   | {}              | PVC annotations                                           |
| persistence.data.accessModes           | array    | [ReadWriteMany] | Data PVC access modes                                     |
| persistence.data.mountPath             | string   | ""              | Mount path for data PVC                                   |
| persistence.data.subPath               | string   | ""              | SubPath for data PVC                                      |
| persistence.data.subDirs               | array    | []              | Subdirectories to create                                  |
| volumes                                | array    | []              | Additional volumes                                        |
| volumeMounts                           | array    | []              | Additional volumeMounts                                   |
| env                                    | object   | {}              | Extra env variables                                       |
| envFrom                                | array    | []              | Extra envFrom                                             |
| secrets.lidarr.existingSecret          | string   | ""              | Existing API key secret                                   |
| secrets.lidarr.apikey                  | string   | ""              | API key                                                   |
| secrets.lidarr.name                    | string   | ""              | Secret name                                               |
| secrets.postgres.existingSecret        | string   | ""              | Existing Postgres secret                                  |
| secrets.postgres.username              | string   | ""              | Postgres username                                         |
| secrets.postgres.password              | string   | ""              | Postgres password                                         |
| secrets.postgres.name                  | string   | ""              | Postgres secret name                                      |
| lidarr.app.InstanceName                | string   | ""              | [commented] app InstanceName                              |
| lidarr.app.Theme                       | string   | ""              | [commented] UI Theme                                      |
| lidarr.auth.Enabled                    | string   | ""              | [commented] Whether auth is enabled                       |
| lidarr.auth.Method                     | string   | ""              | [commented] Auth method                                   |
| lidarr.auth.Required                   | string   | ""              | [commented] Auth required flag                            |
| lidarr.log.Level                       | string   | ""              | [commented] Log level                                     |
| lidarr.log.FilterSentryEvents          | string   | ""              | [commented] Sentry filter                                 |
| lidarr.log.Rotate                      | string   | ""              | [commented] Log rotation                                  |
| lidarr.log.SizeLimit                   | string   | ""              | [commented] Log size limit                                |
| lidarr.log.Sql                         | string   | ""              | [commented] SQL logging                                   |
| lidarr.log.ConsoleLevel                | string   | ""              | [commented] Console log level                             |
| lidarr.log.ConsoleFormat               | string   | ""              | [commented] Console format                                |
| lidarr.log.AnalyticsEnabled            | string   | ""              | [commented] Analytics enabled                             |
| lidarr.log.SyslogServer                | string   | ""              | [commented] Syslog server                                 |
| lidarr.log.SyslogPort                  | string   | ""              | [commented] Syslog port                                   |
| lidarr.log.SyslogLevel                 | string   | ""              | [commented] Syslog level                                  |
| lidarr.log.DbEnabled                   | string   | ""              | [commented] DB logging                                    |
| lidarr.postgres.Host                   | string   | ""              | [commented] Postgres host                                 |
| lidarr.postgres.Port                   | string   | ""              | [commented] Postgres port                                 |
| lidarr.postgres.MainDb                 | string   | ""              | [commented] Main DB                                       |
| lidarr.postgres.LogDb                  | string   | ""              | [commented] Log DB                                        |
| lidarr.server.UrlBase                  | string   | ""              | [commented] URL base                                      |
| lidarr.server.Port                     | string   | ""              | [commented] Server port                                   |
| ingress.ingressClassName               | string   | ""              | IngressClassName                                          |
| ingress.hosts                          | array    | []              | Ingress hosts                                             |
| ingress.tls                            | array    | []              | TLS settings                                              |
| ingress.web.enabled                    | boolean  | true            | Enable web ingress                                        |
| ingress.web.labels                     | object   | {}              | Web ingress labels                                        |
| ingress.web.annotations                | object   | {}              | Web ingress annotations                                   |
| ingress.api.enabled                    | boolean  | false           | Enable API ingress                                        |
| ingress.api.labels                     | object   | {}              | API ingress labels                                        |
| ingress.api.annotations                | object   | {}              | API ingress annotations                                   |
| podSecurityContext.runAsUser           | integer  | 1000            | runAsUser                                                 |
| podSecurityContext.runAsGroup          | integer  | 1000            | runAsGroup                                                |
| podSecurityContext.fsGroup             | integer  | 1000            | fsGroup                                                   |
| podSecurityContext.fsGroupChangePolicy | string   | OnRootMismatch   | fsGroupChangePolicy                                       |
| securityContext.allowPrivilegeEscalation| boolean | false           | Privilege escalation                                      |
| securityContext.capabilities.drop      | array    | [ALL]           | Capabilities to drop                                      |
| securityContext.readOnlyRootFilesystem | boolean  | true            | Read-only root                                           |
| securityContext.runAsNonRoot           | boolean  | true            | Enforce non-root                                         |
| securityContext.privileged             | boolean  | false           | Disable privileged                                       |
| securityContext.seccompProfile.type    | string   | RuntimeDefault   | Seccomp profile                                          |
| probes.livenessProbe                   | object   | {}              | Liveness probe configuration                              |
| probes.readinessProbe                  | object   | {}              | Readiness probe configuration                             |
| probes.startupProbe                    | null     | null            | Startup probe configuration                               |
| resources                              | object   | {}              | Resource requests & limits                                |
| serviceAccount.create                  | boolean  | true            | Create ServiceAccount                                     |
| serviceAccount.automount               | boolean  | true            | Automount ServiceAccount token                            |
| serviceAccount.annotations             | object   | {}              | ServiceAccount annotations                                |
| serviceAccount.name                    | string   | ""              | ServiceAccount name                                       |
| service.type                           | string   | ClusterIP       | Service type                                             |
| service.port                           | integer  | 8686            | Service port                                             |
| service.labels                         | object   | {}              | Service labels                                           |
| networkPolicy.enabled                  | boolean  | false           | Enable NetworkPolicy                                     |
| networkPolicy.ingress                  | array    | []              | NetworkPolicy ingress rules                              |
| networkPolicy.egress                   | array    | []              | NetworkPolicy egress rules                               |
| nodeSelector                           | object   | {}              | Node selector                                            |
| tolerations                            | array    | []              | Pod tolerations                                          |
| affinity                               | object   | {}              | Pod affinity                                             |
| extraManifests                         | array    | []              | Additional manifests                                     |

## Links

- [Lidarr Wiki](https://wiki.servarr.com/en/lidarr)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
