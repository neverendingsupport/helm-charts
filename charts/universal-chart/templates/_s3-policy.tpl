{{/* Append the transport deny without modifying caller-supplied statements or metadata. */}}
{{- define "universal-chart.bucketPolicy" -}}
{{- $policy := deepCopy (.policy | default (dict "Version" "2012-10-17")) -}}
{{- if .requireHTTPS -}}
  {{- $arn := printf "arn:aws:s3:::%s" .s3bucketName -}}
  {{- $deny := dict
      "Effect" "Deny"
      "Principal" "*"
      "Action" "s3:*"
      "Resource" (list $arn (printf "%s/*" $arn))
      "Condition" (dict "Bool" (dict "aws:SecureTransport" "false")) -}}
  {{- $statements := $policy.Statement | default (list) -}}
  {{- if kindIs "map" $statements -}}
    {{- $statements = list $statements -}}
  {{- end -}}
  {{- $_ := set $policy "Statement" (append $statements $deny) -}}
{{- end -}}
{{- $policy | mustToJson -}}
{{- end -}}
