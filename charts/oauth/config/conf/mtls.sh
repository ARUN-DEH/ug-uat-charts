{{- if (eq .Values.deploy true) -}}
{{- if (eq .Values.tls.mtls true) }}
#!/bin/sh
if [ $(curl -o -s -w "%{http_code}" https://{{ .Values.name }}:{{ .Values.ports.https }}/openauth/oauth/check --key /opt/oauth/config/certs/key.pem --cert /opt/oauth/config/certs/cert.pem --cacert /opt/oauth/config/certs/ca-crt.pem) != "200" ]
then
exit 1
fi
{{ end }}
{{- end }}