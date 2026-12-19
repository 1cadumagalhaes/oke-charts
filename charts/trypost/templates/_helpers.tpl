{{- define "trypost.name" -}}
trypost
{{- end -}}
{{- define "trypost.fullname" -}}
{{- printf "%s-%s" .Release.Name (include "trypost.name" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- define "trypost.labels" -}}
app.kubernetes.io/name: {{ include "trypost.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
