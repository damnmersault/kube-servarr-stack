{{/*
Expand the name of the chart.
*/}}
{{- define "autobrr.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "autobrr.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "autobrr.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "autobrr.labels" -}}
helm.sh/chart: {{ include "autobrr.chart" . }}
{{ include "autobrr.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "autobrr.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "autobrr.selectorLabels" -}}
app.kubernetes.io/name: {{ include "autobrr.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "autobrr.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "autobrr.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Common annotations
*/}}
{{- define "autobrr.annotations" -}}
{{- with .Values.annotations }}
{{ toYaml . | nindent 0 }}
{{- end }}
{{- end -}}

{{/*
Create the name of the config pvc to use
*/}}
{{- define "autobrr.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "autobrr.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the autobrr secret to use
*/}}
{{- define "autobrr.sessionSecretName" -}}
{{- if .Values.secrets.session.existingSecret }}
{{- .Values.secrets.session.existingSecret }}
{{- else }}
{{- default (printf "%s-session-secret" (include "autobrr.fullname" .)) .Values.secrets.session.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the postgres credential secret to use
*/}}
{{- define "autobrr.postgresSecretName" -}}
{{- if .Values.secrets.postgres.existingSecret }}
{{- .Values.secrets.postgres.existingSecret }}
{{- else }}
{{- default (printf "%s-postgres-credentials" (include "autobrr.fullname" .)) .Values.secrets.postgres.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the autobrr secret to use
*/}}
{{- define "autobrr.oidcSecretName" -}}
{{- if .Values.secrets.oidc.existingSecret }}
{{- .Values.secrets.oidc.existingSecret }}
{{- else }}
{{- default (printf "%s-oidc-secret" (include "autobrr.fullname" .)) .Values.secrets.oidc.name }}
{{- end }}
{{- end }}