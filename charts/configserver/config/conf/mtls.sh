{{- if (eq .Values.deploy true) -}}
{{- if (eq .Values.tls.mtls true) }}
#!/bin/sh
if [ $(curl -o -s -w "%{http_code}" -u configuser:password https://{{ .Values.name }}:{{ .Values.ports.https }}/{{ .Values.contextName }}/actuator/health --key /opt/tomcat/conf/certs/key.pem --cert /opt/tomcat/conf/certs/cert.pem --cacert /opt/tomcat/conf/certs/ca-crt.pem) != "200" ]
then
exit 1
fi
{{ end }}
{{- end }}