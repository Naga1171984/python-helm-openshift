{{- define "python-simple.name" -}}
{{- default .Chart.Name .Values.nameOverride -}}
{{- end -}}

{{- define "python-simple.fullname" -}}
{{- printf "%s-%s" (include "python-simple.name" .) .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
