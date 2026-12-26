{{/*
Validates the Lab UI values and returns "true" when a sign-in mode is configured. Every template that renders a Lab
UI object calls this, so the settings and the RBAC can never disagree: an invalid value fails the whole render.
*/}}
{{- define "lab-operators.uiSignIn" -}}
{{- $ui := .Values.ui -}}
{{- $mode := $ui.resourceEditing.updateResources | toString -}}
{{- if not (has $mode (list "gitopsOnly" "allowed")) -}}
{{- fail (printf "ui.resourceEditing.updateResources must be gitopsOnly or allowed, not %q" $mode) -}}
{{- end -}}
{{- $secrets := $ui.secretEditing.mode | toString -}}
{{- if not (has $secrets (list "disabled" "create" "manage")) -}}
{{- fail (printf "ui.secretEditing.mode must be disabled, create or manage, not %q" $secrets) -}}
{{- end -}}
{{- $signIn := or $ui.auth.passwordLogin $ui.auth.keycloak.enabled -}}
{{- if and (not $signIn) (or (eq $mode "allowed") (ne $secrets "disabled")) -}}
{{- fail "ui.resourceEditing and ui.secretEditing need a sign-in mode: set ui.auth.passwordLogin or ui.auth.keycloak.enabled" -}}
{{- end -}}
{{- if and $ui.auth.passwordLogin (not $ui.auth.existingSecret) -}}
{{- fail "ui.auth.passwordLogin needs ui.auth.existingSecret, a Secret you create in the release namespace" -}}
{{- end -}}
{{- if and $ui.auth.keycloak.enabled (not $ui.auth.keycloak.authority) -}}
{{- fail "ui.auth.keycloak.enabled needs ui.auth.keycloak.authority" -}}
{{- end -}}
{{- range $ui.env -}}
{{- if regexMatch "(?i)^(ResourceEditing|SecretEditing|Security|Kubernetes)(__|:)" .name -}}
{{- fail (printf "ui.env must not set %s: use the ui values, which keep the setting and the RBAC together" .name) -}}
{{- end -}}
{{- end -}}
{{- if $signIn -}}true{{- end -}}
{{- end }}
