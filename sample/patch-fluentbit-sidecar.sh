# =====================================================================================
# Name: patch-fluentbit-sidecar.sh
# Author: Anil Kumar
# Version: 1.0
# Purpose: This script can is used to patch the apps deployment with sidecar container of fluent-bit
#          This is not meant for production use and is supposed to be used for dev and test area
# =====================================================================================
#!/bin/bash


for deployid in authentication deh deh-admin limits oauth;
    do 
       echo ">> Patching $deployid <<";
       log_mountPath='/opt/log/';
	   if [ $deployid == "oauth" ]
	   then
	     log_mountPath='/opt/oauth/logs'
	   fi
       echo $log_mountPath : $deployid
       kubectl patch deployment $deployid --patch "spec:
  template:
    spec:
      containers:
      - name: $deployid
        volumeMounts:
          - name: logging-vol
            mountPath: $log_mountPath
      volumes:
        - name: logging-vol
          emptyDir: {}";
		  
       kubectl patch deployment $deployid --patch "spec:
  template:
    spec:
      containers:
      - name: fluent-bit
        image: "evdtr.ad.infosys.com/channels_common/fluent-bit:1.6.4"
        imagePullPolicy: IfNotPresent
        volumeMounts:
          - name: log-config
            mountPath: /fluent-bit/etc/
          - name: logging-vol
            mountPath: $log_mountPath
        resources:
          limits:
            cpu: 100m
            memory: 300Mi
          requests:
            cpu: 100m
            memory: 300Mi
      volumes:
        - name: logging-vol
          emptyDir: {}
        - name: log-config
          configMap:
            name: $deployid-fluentbit-config";
			
    done;