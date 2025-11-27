{{- /*
Return the name of the chart
*/ -}}
{{- define "promotions-ms.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- /*
Return the full name of the release
*/ -}}
{{- define "promotions-ms.fullname" -}}
{{- $name := include "promotions-ms.name" . -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}

{{- /*
Return the labels for all resources
*/ -}}
{{- define "promotions-ms.labels" -}}
app.kubernetes.io/name: {{ include "promotions-ms.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
