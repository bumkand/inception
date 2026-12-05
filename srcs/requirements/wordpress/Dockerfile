FROM debian:bookworm

# Install php-fpm process webserv requests | connect databases
RUN apt update && \
	apt install -y php8.2-fpm php8.2-mysql

WORKDIR /var/www/html
