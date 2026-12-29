{{- define "ash-operator.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "ash-operator.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{- define "ash-operator.serviceAccountName" -}}
{{- if .Values.serviceAccount.name -}}
{{- .Values.serviceAccount.name -}}
{{- else -}}
{{- include "ash-operator.fullname" . -}}
{{- end -}}
{{- end -}}

{{- define "ash-operator.adhocTlsSecret" -}}
{{- .Values.sessions.adhoc.tls.secretName | default (printf "%s-adhoc-tls" (include "ash-operator.fullname" .)) -}}
{{- end -}}

{{- define "ash-operator.skillsClaim" -}}
{{- .Values.skills.volume.existingClaim | default (printf "%s-skills" (include "ash-operator.fullname" . | trunc 55 | trimSuffix "-")) -}}
{{- end -}}
