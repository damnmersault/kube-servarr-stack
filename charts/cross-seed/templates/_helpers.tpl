{{/*
Expand the name of the chart.
*/}}
{{- define "cross-seed.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "cross-seed.fullname" -}}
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
{{- define "cross-seed.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "cross-seed.labels" -}}
helm.sh/chart: {{ include "cross-seed.chart" . }}
{{ include "cross-seed.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "cross-seed.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "cross-seed.selectorLabels" -}}
app.kubernetes.io/name: {{ include "cross-seed.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "cross-seed.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "cross-seed.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the pvc config to use
*/}}
{{- define "cross-seed.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "cross-seed.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the torrents pvc to use
*/}}
{{- define "cross-seed.torrentsPersistenceName" -}}
{{- if .Values.persistence.torrents.existingClaim }}
{{- .Values.persistence.torrents.existingClaim }}
{{- else }}
{{- default (printf "%s-torrents" (include "cross-seed.fullname" .)) .Values.persistence.torrents.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the data pvc to use
*/}}
{{- define "cross-seed.dataPersistenceName" -}}
{{- if .Values.persistence.data.existingClaim }}
{{- .Values.persistence.data.existingClaim }}
{{- else }}
{{- default (printf "%s-data" (include "cross-seed.fullname" .)) .Values.persistence.data.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the api secret to use
*/}}
{{- define "cross-seed.secretApiName" -}}
{{- if .Values.secrets.crossSeed.existingSecret }}
{{- .Values.secrets.crossSeed.existingSecret }}
{{- else }}
{{- default (printf "%s-api-key" (include "cross-seed.fullname" .)) .Values.secrets.crossSeed.name }}
{{- end }}
{{- end }}