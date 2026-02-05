{{/*
Expand the name of the chart.
*/}}
{{- define "configarr.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "configarr.fullname" -}}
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
{{- define "configarr.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "configarr.labels" -}}
helm.sh/chart: {{ include "configarr.chart" . }}
{{ include "configarr.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "configarr.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "configarr.selectorLabels" -}}
app.kubernetes.io/name: {{ include "configarr.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "configarr.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "configarr.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Common annotations
*/}}
{{- define "configarr.annotations" -}}
{{- with .Values.annotations }}
{{ toYaml . | nindent 0 }}
{{- end }}
{{- end -}}

{{/*
Create the name of the config pvc to use
*/}}
{{- define "configarr.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "configarr.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the repos pvc to use
*/}}
{{- define "configarr.reposPersistenceName" -}}
{{- if .Values.persistence.repos.existingClaim }}
{{- .Values.persistence.repos.existingClaim }}
{{- else }}
{{- default (printf "%s-repos" (include "configarr.fullname" .)) .Values.persistence.repos.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the cfs pvc to use
*/}}
{{- define "configarr.cfsPersistenceName" -}}
{{- if .Values.persistence.cfs.existingClaim }}
{{- .Values.persistence.cfs.existingClaim }}
{{- else }}
{{- default (printf "%s-cfs" (include "configarr.fullname" .)) .Values.persistence.cfs.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the templates pvc to use
*/}}
{{- define "configarr.templatesPersistenceName" -}}
{{- if .Values.persistence.templates.existingClaim }}
{{- .Values.persistence.templates.existingClaim }}
{{- else }}
{{- default (printf "%s-templates" (include "configarr.fullname" .)) .Values.persistence.templates.name }}
{{- end }}
{{- end }}