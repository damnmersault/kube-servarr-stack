# prowlarr

A Helm chart for deploying [Prowlarr](https://wiki.servarr.com/en/prowlarr), an indexer manager for Usenet and torrent indexers (Sonarr, Radarr, Lidarr, etc).

## Overview

This chart installs Prowlarr as a StatefulSet with:

- Configurable container image  
- PVC for configuration  
- Secrets for API key and PostgreSQL credentials  
- Environment-variable configuration via `prowlarr` block  
- ServiceAccount, NetworkPolicy, SecurityContext  
- Probes (liveness, readiness, startup)  
- Optional Web & API Ingress  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- A namespace for the release  
- StorageClass for PVCs  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/prowlarr \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/prowlarr \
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
  tag: "v1.3.0"
persistence:
  config:
    size: "200Mi"
    storageClass: "standard"
secrets:
  prowlarr:
    apikey: "my-prowlarr-key"
    name: "prowlarr-apikey-secret"
  postgres:
    username: "prowlarr"
    password: "securePass!"
    name: "prowlarr-pg-secret"
prowlarr:
  app:
    InstanceName: "MyProwlarr"
  log:
    Level: "info"
  server:
    UrlBase: ""
    Port: 9696
ingress:
  web:
    enabled: true
    hosts:
      - host: "prowlarr.example.com"
```

## Values

| Key                             | Type     | Default            | Description                              |
|---------------------------------|----------|--------------------|------------------------------------------|
| image.registry                  | string   | ghcr.io            | Container image registry                 |
| image.repository                | string   | home-operations/prowlarr | Container image repository     |
| image.tag                       | string   | ""                 | Image tag                                |
| image.sha                       | string   | ""                 | Image digest                             |
| image.pullPolicy                | string   | IfNotPresent       | Image pull policy                        |
| imagePullSecrets                | array    | []                 | Image pull secrets                       |
| nameOverride                    | string   | ""                 | Override chart name                      |
| fullnameOverride                | string   | ""                 | Override full resource names             |
| podAnnotations                  | object   | {}                 | Pod annotations                          |
| podLabels                       | object   | {}                 | Pod labels                               |
| persistence.config.existingClaim| string   | ""                 | Use existing PVC for config              |
| persistence.config.storageClass | string   | ""                 | PVC StorageClass                         |
| persistence.config.size         | string   | ""                 | Config PVC size                          |
| persistence.config.annotations  | object   | {}                 | PVC annotations                          |
| persistence.config.accessModes  | array    | [ReadWriteOnce]    | PVC access modes                         |
| persistence.config.name         | string   | ""                 | PVC name                                 |
| persistence.config.volumeName   | string   | ""                 | PVC volumeName                           |
| volumes                         | array    | []                 | Extra volumes                            |
| volumeMounts                    | array    | []                 | Extra volumeMounts                       |
| env                             | object   | {}                 | Additional environment variables         |
| envFrom                         | array    | []                 | envFrom (configMap/secretRefs)           |
| secrets.prowlarr.existingSecret | string   | ""                 | Existing API key secret                  |
| secrets.prowlarr.apikey         | string   | ""                 | Prowlarr API key                         |
| secrets.prowlarr.name           | string   | ""                 | Secret name                              |
| secrets.postgres.existingSecret | string   | ""                 | Existing Postgres secret                 |
| secrets.postgres.username       | string   | ""                 | Postgres username                        |
| secrets.postgres.password       | string   | ""                 | Postgres password                        |
| secrets.postgres.name           | string   | ""                 | Postgres secret name                     |
| prowlarr.app.InstanceName       | string   | ""                 | [commented] Application instance name    |
| prowlarr.app.Theme              | string   | ""                 | [commented] UI Theme                     |
| prowlarr.auth.Enabled           | string   | ""                 | [commented] Authentication enabled       |
| prowlarr.auth.Method            | string   | ""                 | [commented] Auth method                  |
| prowlarr.auth.Required          | string   | ""                 | [commented] Auth required flag           |
| prowlarr.log.Level              | string   | ""                 | [commented] Log level                    |
| prowlarr.log.FilterSentryEvents | string   | ""                 | [commented] Sentry filter                |
| prowlarr.log.Rotate             | string   | ""                 | [commented] Log rotation                 |
| prowlarr.log.SizeLimit          | string   | ""                 | [commented] Log size limit               |
| prowlarr.log.Sql                | string   | ""                 | [commented] SQL logging                  |
| prowlarr.log.ConsoleLevel       | string   | ""                 | [commented] Console log level            |
| prowlarr.log.ConsoleFormat      | string   | ""                 | [commented] Console format               |
| prowlarr.log.AnalyticsEnabled   | string   | ""                 | [commented] Analytics enabled            |
| prowlarr.log.SyslogServer       | string   | ""                 | [commented] Syslog server                |
| prowlarr.log.SyslogPort         | string   | ""                 | [commented] Syslog port                  |
| prowlarr.log.SyslogLevel        | string   | ""                 | [commented] Syslog level                 |
| prowlarr.log.DbEnabled          | string   | ""                 | [commented] DB logging                   |
| prowlarr.postgres.Host          | string   | ""                 | [commented] Postgres host                |
| prowlarr.postgres.Port          | string   | ""                 | [commented] Postgres port                |
| prowlarr.postgres.MainDb        | string   | ""                 | [commented] Main DB                      |
| prowlarr.postgres.LogDb         | string   | ""                 | [commented] Log DB                       |
| prowlarr.server.UrlBase         | string   | ""                 | [commented] URL base                     |
| prowlarr.server.Port            | string   | ""                 | [commented] Server port                  |
| ingress.ingressClassName        | string   | ""                 | IngressClassName                         |
| ingress.hosts                   | array    | []                 | Ingress hosts                            |
| ingress.tls                     | array    | []                 | TLS settings                             |
| ingress.web.enabled             | boolean  | true               | Enable web ingress                       |
| ingress.web.labels              | object   | {}                 | Web ingress labels                       |
| ingress.web.annotations         | object   | {}                 | Web ingress annotations                  |
| ingress.api.enabled             | boolean  | false              | Enable API ingress                       |
| ingress.api.labels              | object   | {}                 | API ingress labels                       |
| ingress.api.annotations         | object   | {}                 | API ingress annotations                  |
| podSecurityContext.runAsUser    | integer  | 1000               | runAsUser                                |
| podSecurityContext.runAsGroup   | integer  | 1000               | runAsGroup                               |
| podSecurityContext.fsGroup      | integer  | 1000               | fsGroup                                  |
| podSecurityContext.fsGroupChangePolicy | string | OnRootMismatch | fsGroupChangePolicy                      |
| securityContext.allowPrivilegeEscalation | boolean | false        | Privilege escalation                     |
| securityContext.capabilities.drop | array  | [ALL]              | Capabilities to drop                     |
| securityContext.readOnlyRootFilesystem | boolean | true         | Read-only root                           |
| securityContext.runAsNonRoot    | boolean  | true               | Enforce non-root                         |
| securityContext.privileged      | boolean  | false              | Disable privileged                       |
| securityContext.seccompProfile.type | string | RuntimeDefault    | Seccomp profile                          |
| probes.livenessProbe            | object   | {}                 | Liveness probe configuration              |
| probes.readinessProbe           | object   | {}                 | Readiness probe configuration             |
| probes.startupProbe             | null     | null               | Startup probe configuration               |
| resources                       | object   | {}                 | Resource requests & limits                |
| serviceAccount.create           | boolean  | true               | Create ServiceAccount                     |
| serviceAccount.automount        | boolean  | true               | Automount ServiceAccount token            |
| serviceAccount.annotations      | object   | {}                 | ServiceAccount annotations                |
| serviceAccount.name             | string   | ""                 | ServiceAccount name                       |
| service.type                    | string   | ClusterIP          | Service type                              |
| service.port                    | integer  | 9696               | Service port                              |
| service.labels                  | object   | {}                 | Service labels                            |
| networkPolicy.enabled           | boolean  | false              | Enable NetworkPolicy                      |
| networkPolicy.ingress           | array    | []                 | NetworkPolicy ingress rules               |
| networkPolicy.egress            | array    | []                 | NetworkPolicy egress rules                |
| nodeSelector                    | object   | {}                 | Node selector                             |
| tolerations                     | array    | []                 | Pod tolerations                           |
| affinity                        | object   | {}                 | Pod affinity                              |
| extraManifests                  | array    | []                 | Additional manifests                      |

## Links

- [Prowlarr Wiki](https://wiki.servarr.com/en/prowlarr)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
