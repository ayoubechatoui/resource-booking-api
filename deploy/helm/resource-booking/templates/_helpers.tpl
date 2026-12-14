{{/* Nom de base des objets : le nom de la release Helm, par exemple booking-staging */}}
{{- define "booking.fullname" -}}
{{- .Release.Name | trunc 50 | trimSuffix "-" -}}
{{- end -}}

{{/* Étiquettes communes à tous les objets */}}
{{- define "booking.labels" -}}
app.kubernetes.io/part-of: resource-booking
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}
