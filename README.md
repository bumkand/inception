# inception
Docker learning


openssl req

openssl – spustenie OpenSSL nástroja.
req – práca s certifikačnými požiadavkami (CSR) a vytváranie certifikátov.

Parameter	Význam
-x509 – vytvorí self-signed certifikát.
-nodes – privátny kľúč nebude šifrovaný heslom.
-days 365 – platnosť 365 dní.
-newkey rsa:2048 – vytvorí nový RSA kľúč s veľkosťou 2048 bitov.
-keyout – cesta k privátnemu kľúču.
-out – cesta k certifikátu.
-subj – identita certifikátu.