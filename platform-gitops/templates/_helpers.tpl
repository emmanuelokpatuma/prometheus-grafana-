{{- define "platform-gitops.fullname" -}}
{{- printf "%s" .Chart.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "platform-gitops.namespace" -}}
{{- . | trunc 63 | trimSuffix "-" -}}
{{- end -}}
