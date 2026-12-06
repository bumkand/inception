FROM debian:bookworm

# Install php-fpm process (php scripts) webserv requests | connect databases
RUN apt update && \
	apt install -y php8.2-fpm php8.2-mysql curl tar

WORKDIR /var/www/html

# Send request (download) to webserv | unzip archive | remove downloaded file
RUN curl https://wordpress.org/latest.tar.gz -o latest.tar.gz && \
	tar --strip-components=1 -xzf latest.tar.gz && \
	rm -rf latest.tar.gz

# Copy php-fpm pool configuration
COPY conf/www.conf /etc/php/8.2/fpm/pool.d/www.conf

# -F foreground process pid1
CMD ["php-fpm8.2", "-F"]

