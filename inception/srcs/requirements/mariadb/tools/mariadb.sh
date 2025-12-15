#!/bin/bash

# Start the service to perform init
service mariadb start 

# Wait for startup
sleep 5

# Create Database and User if they don't exist
mariadb -e "CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;"
mariadb -e "CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';"
mariadb -e "GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%';"
mariadb -e "FLUSH PRIVILEGES;"

# Shutdown the temp service
mysqladmin -u root -p$MYSQL_ROOT_PASSWORD shutdown

# Start properly in safe mode listening on all interfaces
exec mysqld_safe --bind-address=0.0.0.0