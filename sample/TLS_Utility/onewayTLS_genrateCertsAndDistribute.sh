# =======================================================================================================
# Name: onewayTLS_genrateCertsAndDistribute.sh
# Version: 1.0
# Purpose: This script will generate the certificate and place them in the required locations.
#          This script is to be used when planning to use one way TLS (mTLS) mode setup for end to end TLS
#         The script makes use of certconfig.txt and csrconfig.txt as input which should be modified based on 
#         what services are being deployed for the DNS entries in the config files.
# ========================================================================================================
#!/bin/bash

#generate the CA Certificate 
openssl req -new -x509 -days 9999 -keyout ca-key.pem -out ca-crt.pem -nodes -subj "/C=IN/ST=KA/L=/O=EV/CN=CA"

#generate the RSA private key
openssl genpkey -outform PEM -algorithm RSA -pkeyopt rsa_keygen_bits:2048 -out key.pem

#Create the CSR 
openssl req -new -nodes -key key.pem -config csrconfig.txt -out cert.csr

#CA-sign your CSR 
openssl x509 -req -in cert.csr -days 730 -CA ca-crt.pem -CAkey ca-key.pem -CAcreateserial -set_serial 1346343323 -extfile 'certconfig.txt' -extensions req_ext -out cert.pem

#Importing the CA certificate in truststore
keytool -import -alias root -keystore cacerts.jks -trustcacerts -file ca-crt.pem -storepass changeit -noprompt

#create certkey.pem combined certificate for HA-proxy
cat {cert,key}.pem > certkey.pem 

echo "Copying the Cert to configserver certs folder"
cp {cert,key}.pem   ../../charts/configserver/secrets/certs/

echo "Copying the Cert to deh certs folder"
cp {cert,key}.pem   ../../charts/deh/secrets/certs/
cp cacerts.jks ../../charts/deh/secrets/certs/

echo "Copying the Cert to authentication certs folder"
cp {cert,key}.pem ../../charts/authentication/secrets/certs/
cp cacerts.jks ../../charts/authentication/secrets/certs/

echo "Copying the Cert to limits certs folder"
cp {cert,key}.pem   ../../charts/limits/secrets/certs/
cp cacerts.jks ../../charts/limits/secrets/certs/

echo "Copying the Cert to deh-admin certs folder"
cp {cert,key}.pem   ../../charts/deh-admin/secrets/certs/
cp cacerts.jks ../../charts/deh-admin/secrets/certs/

echo "Copying the Cert to deh-batch certs folder"
cp cacerts.jks  ../../charts/deh-batch/secrets/certs/

echo "Copying the Cert to oauth certs folder"
cp {cert,key,ca-crt}.pem   ../../charts/oauth/secrets/certs/

echo "Copying the Cert to directbanking certs folder"
cp {cert,key}.pem  ../../charts/directbanking/secrets/certs/
cp cacerts.jks ../../charts/directbanking/secrets/certs/

echo "Copying the Cert to enterprise-consent certs folder"
cp {cert,key}.pem  ../../charts/enterprise-consent/secrets/certs/
cp cacerts.jks  ../../charts/enterprise-consent/secrets/certs/

echo "Copying the Cert to redis certs folder"
cp {cert,key,ca-crt}.pem   ../../charts/redis/secrets/certs/

echo "Copying the Cert to nginx certs folder"
cp {cert,key}.pem   ../../charts/nginx/nginx-certs/

echo "Copying the Cert to ha-proxy certs folder"
cp {cert,key,certkey}.pem   ../../charts/ha-proxy/ha-proxy-certs/

