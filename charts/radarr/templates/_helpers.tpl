{{/*
Expand the name of the chart.
*/}}
{{- define "radarr.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "radarr.fullname" -}}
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
{{- define "radarr.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "radarr.labels" -}}
helm.sh/chart: {{ include "radarr.chart" . }}
{{ include "radarr.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "radarr.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "radarr.selectorLabels" -}}
app.kubernetes.io/name: {{ include "radarr.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "radarr.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "radarr.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Common annotations
*/}}
{{- define "radarr.annotations" -}}
{{- with .Values.annotations }}
{{ toYaml . | nindent 0 }}
{{- end }}
{{- end -}}

{{/*
Create the name of the config pvc to use
*/}}
{{- define "radarr.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "radarr.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the data pvc to use
*/}}
{{- define "radarr.dataPersistenceName" -}}
{{- if .Values.persistence.data.existingClaim }}
{{- .Values.persistence.data.existingClaim }}
{{- else }}
{{- default (printf "%s-data" (include "radarr.fullname" .)) .Values.persistence.data.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the radarr secret to use
*/}}
{{- define "radarr.apiSecretName" -}}
{{- if .Values.secrets.radarr.existingSecret }}
{{- .Values.secrets.radarr.existingSecret }}
{{- else }}
{{- default (printf "%s-api-key" (include "radarr.fullname" .)) .Values.secrets.radarr.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the postgres credential secret to use
*/}}
{{- define "radarr.postgresSecretName" -}}
{{- if .Values.secrets.postgres.existingSecret }}
{{- .Values.secrets.postgres.existingSecret }}
{{- else }}
{{- default (printf "%s-postgres-credentials" (include "radarr.fullname" .)) .Values.secrets.postgres.name }}
{{- end }}
{{- end }}