# =====================================================================================
# Name: podToPodComm.sh
# Author: Anil Kumar
# Version: 1.0
# Purpose: This script can be used to check if there is any pod to pod communication issue with the deployed apps in containerized area
#		   Also looks for any abnormal events in the namespace
# ==============================================================================================================================
#!/bin/bash

# Kuberneets Version
echo -e "Kubernetes Version";
kubectl version --short=true;

export OK=200
export AUTH_HEALTH_CHECK=authentication:9090/auth/health
export CONFIG_HEALTH_CHECK=configserver:8080/configserver/actuator/health
export DEH_HEALTH_CHECK=deh:9090/deh/health
export DEHADMIN_HEALTH_CHECK=deh-admin:9090/dehadmin/health
export LIMITS_HEALTH_CHECK=limits:9090/limits/health
export OAUTH_HEALTH_CHECK=oauth:9090/openauth/oauth/check
 
# Logic for checking communication link from one application pod to another applicatino pod via service
# Sometimes an application gets deployed on a faulty node having network issue and the communication times out
# The logic below is to exec into one App1 and fire curl Health check to all other Application
# This will echo "Some Issue, Please check further" with the failing link to ascertain any issue

for fromApp in deh oauth deh-admin limits 
do
	for target in $AUTH_HEALTH_CHECK $DEH_HEALTH_CHECK $DEHADMIN_HEALTH_CHECK $LIMITS_HEALTH_CHECK $CONFIG_HEALTH_CHECK $OAUTH_HEALTH_CHECK
	do
        sinkapp=`echo $target |cut -d ':' -f1`
		
		echo -e "Checking from $fromApp to $sinkapp ...";
		
		if [ $target == "configserver:8080/configserver/actuator/health" ]
		then
			status_code=$(kubectl exec -it $(kubectl get pods -l app.kubernetes.io/name=$fromApp --no-headers |cut -d ' ' -f1) -c $fromApp -- curl -s -w "%{http_code}\n" $CONFIG_HEALTH_CHECK -u configuser:password -o /dev/null)
		else
			status_code=$(kubectl exec -it $(kubectl get pods -l app.kubernetes.io/name=$fromApp --no-headers |cut -d ' ' -f1) -c $fromApp -- curl -s -w "%{http_code}\n" $target -o /dev/null)
		fi
		
		#Clean up the return status code
		status_code="${status_code//[$'\t\r\n ']}"
		
		if [ "$status_code" -eq $OK ] 
		then
		  echo "Looks Good !"
		else
		  echo "Some Issue in this link, Please check further"
		fi
		
	done;
done;

#Checking the Abnormal Events in your namespace
count=`kubectl get events --no-headers --field-selector type!=Normal | wc -l`
if [ $count -gt 0 ] 
then
	echo "Found $count NOT NORMAL events"
	echo "Run the command \"kubectl get events --field-selector type!=Normal\" to check the issue further"
else
	echo "There are no abnormal events in your namespace"
fi

# Check if there is any FailedScheduling due to Insufficient resource in the cluster
count=`kubectl get events --no-headers | grep Insufficient | wc -l`
if [ $count -gt 0 ] 
then
	echo "Found $count events which have FailedScheduling due to Insufficient resource in the cluster"
	echo "Please raise a JIRA with Infra team!"
	echo "Run the command \"kubectl get events --no-headers | grep Insufficient\" to check the affected ones"
fi
