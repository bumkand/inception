# shebang - which interpreter use to execute script
#!/bin/sh

# exit on error - if something crash script will end
set -e

# check directory
if [ -d /var/lib/mysql/mysql ]; then
	echo "Database already initialized"
else
	echo "Initializing database ..."
	mariadb-install-db --user=mysql --datadir=/var/lib/mysql
fi

# change owner | recursive for all folders and subfolders | user:group
chown -R mysql:mysql /var/lib/mysql

# mariadb server | runs under mysql user | non accepting network connection | process run on background
mariadb --user=mysql --skip-networking &

# temporary server
--socket=/run/mysqld/mysqld.sock

# new directory for unix socket
mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld

