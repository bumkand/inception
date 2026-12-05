FROM debian:bookworm

RUN apt update && \
	apt install -y --no-install-recommends nginx openssl && \
	apt clean && \
	rm -rf /var/lib/apt/lists/*

WORKDIR /etc/nginx/ssl

COPY openssl_req.sh /etc/nginx/openssl_req.sh

RUN sh /etc/nginx/openssl_req.sh

COPY conf/nginx.conf /etc/nginx/nginx.conf

# Check nginx configuration
#RUN nginx -t

CMD ["nginx", "-g", "daemon off;"]