{{- define "openpencil.name" -}}
openpencil
{{- end -}}
{{- define "openpencil.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "openpencil.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- define "openpencil.labels" -}}
app.kubernetes.io/name: {{ include "openpencil.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
