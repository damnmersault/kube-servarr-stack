{{/*
Expand the name of the chart.
*/}}
{{- define "transmission.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "transmission.fullname" -}}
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
{{- define "transmission.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}


{{/*
Common labels
*/}}
{{- define "transmission.labels" -}}
helm.sh/chart: {{ include "transmission.chart" . }}
{{ include "transmission.selectorLabels" . }}
app.kubernetes.io/part-of: {{ include "transmission.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "transmission.selectorLabels" -}}
app.kubernetes.io/name: {{ include "transmission.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "transmission.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "transmission.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Common annotations
*/}}
{{- define "transmission.annotations" -}}
{{- with .Values.annotations }}
{{ toYaml . | nindent 0 }}
{{- end }}
{{- end -}}

{{/*
Create the name of the config pvc to use
*/}}
{{- define "transmission.configPersistenceName" -}}
{{- if .Values.persistence.config.existingClaim }}
{{- .Values.persistence.config.existingClaim }}
{{- else }}
{{- default (printf "%s-config" (include "transmission.fullname" .)) .Values.persistence.config.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the data pvc to use
*/}}
{{- define "transmission.dataPersistenceName" -}}
{{- if .Values.persistence.data.existingClaim }}
{{- .Values.persistence.data.existingClaim }}
{{- else }}
{{- default (printf "%s-data" (include "transmission.fullname" .)) .Values.persistence.data.name }}
{{- end }}
{{- end }}

{{/*
Create the name of the download dir to use
*/}}
{{- define "transmission.downloadDir" -}}
{{- if index .Values.transmission "download-dir" }}
{{- regexReplaceAll "^/*" "/" (index .Values.transmission "download-dir") }}
{{- else }}
{{- regexReplaceAll "^/*" "/" (default "/data" .Values.persistence.data.mountPath) }}
{{- end }}
{{- end }}

{{/*
Create the name of the incomplete dir to use
*/}}
{{- define "transmission.incompleteDir" -}}
{{- if index .Values.transmission "incomplete-dir" }}
{{- regexReplaceAll "^/*" "/" (index .Values.transmission "incomplete-dir") }}
{{- else }}
{{- regexReplaceAll "^/*" "/" (default "/data" .Values.persistence.data.mountPath) }}
{{- end }}
{{- end }}

{{/*
Create the name of the rpc credentials secret to use
*/}}
{{- define "transmission.rpcCredentialsSecretName" -}}
{{- if .Values.secrets.transmission.existingSecret }}
{{- .Values.secrets.transmission.existingSecret }}
{{- else }}
{{- default (printf "%s-rpc-credentials" (include "transmission.fullname" .)) .Values.secrets.transmission.name }}
{{- end }}
{{- end }}