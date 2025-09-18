Below are the pre-req to be followed  before proceeding with helm based deployment in openshift

1. ##create 2 service accounts, graylog-sa is for graylog stack, finacle-sa is for all others
oc create sa <service_account>
eg:oc create sa finacle-sa
eg:oc create sa graylog-sa

2. ##associate scc with project
oc adm policy add-scc-to-user <ssc_name> system:serviceaccount:<project_name>:<service_account>
eg:oc adm policy add-scc-to-user hostmount-anyuid system:serviceaccount:project-deh-poc:finacle-sa
eg:oc adm policy add-scc-to-user privileged system:serviceaccount:project-deh-poc:graylog-sa

3. configure the same under global configuration in values-deh-*-prod.yaml/values-deh-*-dev.yaml
eg: serviceAccount: finacle-sa

4. configure the same under global configuration in values-deh-infra-prod.yaml/values-deh-infra-dev.yaml
eg: graylogServiceAccount: graylog-sa

5. enable the route to access the application over route fo openshift in values-deh-*-prod.yaml/values-deh-*-dev.yaml
eg: routes.enabled = true

Note:
1. Project creation steps are not mentioned. Assume it is already created with oc project <project_name> or from console-ui of openshift.
2. Refer installation document for more information/combination of routes possible like tls for routes and others.
3. oc client is required to access the cluster. Please follow the steps in Document for more details.
4. helm needs to be installed. 
