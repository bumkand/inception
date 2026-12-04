openssl req \
-x509 \
-nodes \
-days 365 \
-newkey rsa:2048 \
-keyout /etc/nginx/ssl/private.key \
-out /etc/nginx/ssl/certificate.crt \
-subj "/C=CZ/ST=PRAGUE/L=PRAGUE/O=42/OU=Student/CN=jaandras.42.fr"