{{/*
Expand the name of the chart.
*/}}
{{- define "nemorosa.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "nemorosa.fullname" -}}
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
{{- define "nemorosa.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "nemorosa.labels" -}}
helm.sh/chart: {{ include "nemorosa.chart" . }}
{{ include "nemorosa.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "nemorosa.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "nemorosa.selectorLabels" -}}
app.kubernetes.io/name: {{ include "nemorosa.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "nemorosa.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "nemorosa.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the config pvc to use
*/}}
{{- define "nemorosa.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "nemorosa.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the torrents pvc to use
*/}}
{{- define "nemorosa.torrentsPersistenceName" -}}
{{- if .Values.persistence.torrents.existingClaim }}
{{- .Values.persistence.torrents.existingClaim }}
{{- else }}
{{- default (printf "%s-torrents" (include "nemorosa.fullname" .)) .Values.persistence.torrents.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the data pvc to use
*/}}
{{- define "nemorosa.dataPersistenceName" -}}
{{- if .Values.persistence.data.existingClaim }}
{{- .Values.persistence.data.existingClaim }}
{{- else }}
{{- default (printf "%s-data" (include "nemorosa.fullname" .)) .Values.persistence.data.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the api secret to use
*/}}
{{- define "nemorosa.secretApiName" -}}
{{- if .Values.secrets.nemorosa.existingSecret }}
{{- .Values.secrets.nemorosa.existingSecret }}
{{- else }}
{{- default (printf "%s-api-key" (include "nemorosa.fullname" .)) .Values.secrets.nemorosa.name }}
{{- end }}
{{- end }}