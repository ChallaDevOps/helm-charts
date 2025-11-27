{{- /*
Return the name of the chart
*/ -}}
{{- define "reports-ms.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- /*
Return the full name of the release
*/ -}}
{{- define "reports-ms.fullname" -}}
{{- $name := include "reports-ms.name" . -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{- /*
Return the labels for all resources
*/ -}}
{{- define "reports-ms.labels" -}}
app.kubernetes.io/name: {{ include "reports-ms.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
