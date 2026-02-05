# autobrr

A Helm chart for deploying [Autobrr](https://autobrr.com), a tool for automated torrent redistribution across trackers (transmission, qBittorrent, etc).

## Overview

This chart installs Autobrr as a StatefulSet with:

- Configurable container image  
- Persistent config PVC  
- Secrets for session API key, PostgreSQL credentials, OIDC  
- Service (ClusterIP) on port 7474  
- Optional Ingress for web UI and API  
- PodSecurityContext & SecurityContext  
- Liveness, readiness, startup probes  
- NetworkPolicy, nodeSelector, affinity, tolerations  

## Prerequisites

- Helm 3.8+ with OCI support  
- Kubernetes 1.20+  
- A namespace for the release  
- A StorageClass (for PVC)  

## Installation

```bash
helm install <release> oci://ghcr.io/damnmersault/charts/autobrr \
  --namespace <namespace> \
  -f values.yaml
```

## Upgrading

```bash
helm upgrade --install <release> oci://ghcr.io/damnmersault/charts/autobrr \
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
  tag: "v0.4.17"
persistence:
  config:
    size: "1Gi"
    storageClass: "standard"
secrets:
  session:
    secret: "my-session-key"
    name: "autobrr-session"
  postgres:
    username: "autobrr"
    password: "securePass123"
    name: "autobrr-pg-secret"
ingress:
  web:
    enabled: true
    hosts:
      - host: "autobrr.example.com"
```

## Values

| Key                                         | Type     | Default                        | Description                                               |
|---------------------------------------------|----------|--------------------------------|-----------------------------------------------------------|
| image.registry                              | string   | ghcr.io                        | Container image registry                                  |
| image.repository                            | string   | autobrr/autobrr                | Container image repository                                |
| image.tag                                   | string   | ""                             | Container image tag                                       |
| image.sha                                   | string   | ""                             | Image digest (immutable)                                  |
| image.pullPolicy                            | string   | IfNotPresent                   | Image pull policy (Always, IfNotPresent, Never)           |
| imagePullSecrets                            | array    | []                             | Image pull secrets                                        |
| nameOverride                                | string   | ""                             | Override chart name                                       |
| fullnameOverride                            | string   | ""                             | Override full resource names                              |
| podAnnotations                              | object   | {}                             | Pod-level annotations                                     |
| podLabels                                   | object   | {}                             | Pod-level labels                                          |
| persistence.config.existingClaim            | string   | ""                             | Use existing PVC claim                                    |
| persistence.config.storageClass             | string   | ""                             | PVC StorageClass                                          |
| persistence.config.size                     | string   | ""                             | PVC size (e.g., 1Gi)                                      |
| persistence.config.annotations              | object   | {}                             | PVC annotations                                           |
| persistence.config.accessModes              | array    | [ReadWriteOnce]                | PVC access modes                                          |
| persistence.config.name                     | string   | ""                             | PVC name                                                  |
| persistence.config.volumeName               | string   | ""                             | PVC volumeName                                            |
| volumes                                     | array    | []                             | Extra volumes                                             |
| volumeMounts                                | array    | []                             | Extra volumeMounts                                        |
| env                                         | object   | {}                             | Extra ENV variables                                       |
| envFrom                                     | array    | []                             | Extra envFrom (configMap/secretRefs)                      |
| secrets.session.existingSecret              | string   | ""                             | Existing session secret                                   |
| secrets.session.secret                      | string   | ""                             | Plaintext session secret                                  |
| secrets.session.name                        | string   | ""                             | Name for session secret                                   |
| secrets.postgres.existingSecret             | string   | ""                             | Existing Postgres secret                                  |
| secrets.postgres.username                   | string   | ""                             | Postgres username                                         |
| secrets.postgres.password                   | string   | ""                             | Postgres password                                         |
| secrets.postgres.name                       | string   | ""                             | Name for Postgres secret                                  |
| secrets.oidc.existingSecret                 | string   | ""                             | Existing OIDC secret                                      |
| secrets.oidc.secret                         | string   | ""                             | Plaintext OIDC secret                                     |
| secrets.oidc.name                           | string   | ""                             | Name for OIDC secret                                      |
| secrets.metrics_users                       | array    | []                             | Additional metrics user secrets                           |
| autobrr.host                                | string   | ""                             | Autobrr host                                              |
| autobrr.port                                | string   | ""                             | Autobrr port                                              |
| autobrr.base_url                            | string   | ""                             | Base URL                                                  |
| autobrr.log_level                           | string   | ""                             | Log level                                                 |
| autobrr.log_path                            | string   | ""                             | Log file path                                             |
| autobrr.log_max_size                        | string   | ""                             | Max size per log file                                     |
| autobrr.log_max_backups                     | string   | ""                             | Number of log backups                                     |
| autobrr.check_for_updates                   | boolean  | false                          | Auto-check for updates                                    |
| autobrr.database_type                       | string   | ""                             | Database type (sqlite, postgres)                          |
| autobrr.postgres_host                       | string   | ""                             | Postgres host                                             |
| autobrr.postgres_port                       | string   | ""                             | Postgres port                                             |
| autobrr.postgres_database                   | string   | ""                             | Database name                                             |
| autobrr.postgres_sslmode                    | string   | ""                             | SSL mode                                                  |
| autobrr.postgres_extra_params               | string   | ""                             | Extra connection params                                   |
| autobrr.oidc_enabed                         | boolean  | false                          | Enable OIDC authentication                                |
| autobrr.oidc_issuer                         | string   | ""                             | OIDC issuer URL                                           |
| autobrr.oidc_client_id                      | string   | ""                             | OIDC client ID                                            |
| autobrr.oidc_redirect_url                   | string   | ""                             | OIDC redirect URL                                         |
| autobrr.oidc_disable_built_in_login         | boolean  | false                          | Disable built-in login                                    |
| autobrr.metrics_host                        | string   | ""                             | Metrics server host                                       |
| autobrr.metrics_port                        | string   | ""                             | Metrics server port                                       |
| autobrr.custom_definitions                  | string   | ""                             | ConfigMap name for custom definitions                     |
| ingress.ingressClassName                    | string   | ""                             | IngressClassName                                          |
| ingress.hosts                               | array    | []                             | Host names for Ingress                                    |
| ingress.tls                                 | array    | []                             | TLS configurations                                        |
| ingress.labels                              | object   | {}                             | Shared Ingress labels                                     |
| ingress.annotations                         | object   | {}                             | Shared Ingress annotations                                |
| ingress.web.enabled                         | boolean  | true                           | Enable web UI ingress                                     |
| ingress.web.labels                          | object   | {}                             | Web Ingress labels                                        |
| ingress.web.annotations                     | object   | {}                             | Web Ingress annotations                                   |
| ingress.api.enabled                         | boolean  | false                          | Enable API ingress                                        |
| ingress.api.labels                          | object   | {}                             | API Ingress labels                                        |
| ingress.api.annotations                     | object   | {}                             | API Ingress annotations                                   |
| podSecurityContext.runAsUser                | integer  | 1000                           | SecurityContext runAsUser                                 |
| podSecurityContext.runAsGroup               | integer  | 1000                           | SecurityContext runAsGroup                                |
| podSecurityContext.fsGroup                  | integer  | 1000                           | SecurityContext fsGroup                                   |
| podSecurityContext.fsGroupChangePolicy      | string   | OnRootMismatch                 | fsGroupChangePolicy                                       |
| securityContext.allowPrivilegeEscalation    | boolean  | false                          | Allow privilege escalation                                |
| securityContext.capabilities.drop           | array    | [ALL]                          | Capabilities to drop                                       |
| securityContext.readOnlyRootFilesystem      | boolean  | true                           | Enforce read-only root filesystem                         |
| securityContext.runAsNonRoot                | boolean  | true                           | Enforce non-root UID                                       |
| securityContext.privileged                  | boolean  | false                          | Disable privileged container                              |
| securityContext.seccompProfile.type         | string   | RuntimeDefault                 | SeccompProfile type                                       |
| probes.livenessProbe                        | object   | {}                             | Liveness probe configuration                              |
| probes.readinessProbe                       | object   | {}                             | Readiness probe configuration                             |
| probes.startupProbe                         | null     | null                           | Startup probe configuration                               |
| resources                                   | object   | {}                             | Resource requests & limits                                |
| serviceAccount.create                       | boolean  | true                           | Create ServiceAccount                                     |
| serviceAccount.automount                     | boolean  | true                           | Automount ServiceAccount token                            |
| serviceAccount.annotations                  | object   | {}                             | ServiceAccount annotations                                |
| serviceAccount.name                         | string   | ""                             | ServiceAccount name                                       |
| service.type                                | string   | ClusterIP                      | Kubernetes Service type                                   |
| service.port                                | integer  | 7474                           | Service port                                              |
| service.labels                              | object   | {}                             | Service labels                                            |
| networkPolicy.enabled                       | boolean  | false                          | Enable NetworkPolicy                                      |
| networkPolicy.ingress                       | array    | []                             | NetworkPolicy ingress rules                               |
| networkPolicy.egress                        | array    | []                             | NetworkPolicy egress rules                                |
| nodeSelector                                | object   | {}                             | Node selector                                             |
| tolerations                                 | array    | []                             | Pod tolerations                                           |
| affinity                                    | object   | {}                             | Pod affinity                                             |
| extraManifests                              | array    | []                             | Additional manifests to render                            |

## Links

- [Autobrr Docs](https://autobrr.com)  
- [Helm OCI Registries](https://helm.sh/docs/topics/registries/)
