{{/*
Expand the name of the chart.
*/}}
{{- define "lidarr.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "lidarr.fullname" -}}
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
{{- define "lidarr.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "lidarr.labels" -}}
helm.sh/chart: {{ include "lidarr.chart" . }}
{{ include "lidarr.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "lidarr.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "lidarr.selectorLabels" -}}
app.kubernetes.io/name: {{ include "lidarr.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "lidarr.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "lidarr.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Common annotations
*/}}
{{- define "lidarr.annotations" -}}
{{- with .Values.annotations }}
{{ toYaml . | nindent 0 }}
{{- end }}
{{- end -}}

{{/*
Create the name of the config pvc to use
*/}}
{{- define "lidarr.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "lidarr.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the data pvc to use
*/}}
{{- define "lidarr.dataPersistenceName" -}}
{{- if .Values.persistence.data.existingClaim }}
{{- .Values.persistence.data.existingClaim }}
{{- else }}
{{- default (printf "%s-data" (include "lidarr.fullname" .)) .Values.persistence.data.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the lidarr secret to use
*/}}
{{- define "lidarr.apiSecretName" -}}
{{- if .Values.secrets.lidarr.existingSecret }}
{{- .Values.secrets.lidarr.existingSecret }}
{{- else }}
{{- default (printf "%s-api-key" (include "lidarr.fullname" .)) .Values.secrets.lidarr.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the postgres credential secret to use
*/}}
{{- define "lidarr.postgresSecretName" -}}
{{- if .Values.secrets.postgres.existingSecret }}
{{- .Values.secrets.postgres.existingSecret }}
{{- else }}
{{- default (printf "%s-postgres-credentials" (include "lidarr.fullname" .)) .Values.secrets.postgres.name }}
{{- end }}
{{- end }}