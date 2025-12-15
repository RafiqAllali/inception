#!/bin/bash

# Wait for MariaDB to be ready
sleep 10

if [ ! -f /var/www/wordpress/wp-config.php ]; then
    wp core download --allow-root
    
    wp config create \
        --dbname=$MYSQL_DATABASE \
        --dbuser=$MYSQL_USER \
        --dbpass=$MYSQL_PASSWORD \
        --dbhost=mariadb \
        --path='/var/www/wordpress' \
        --allow-root

    wp core install \
        --url=$DOMAIN_NAME \
        --title="Inception" \
        --admin_user=$LOGIN \
        --admin_password=$PASSWORD \
        --admin_email="$LOGIN@student.42.fr" \
        --allow-root

    wp user create \
        $NORMALUSER \
        "$NORMALUSER@user.com" \
        --role=author \
        --user_pass=$NORMALUSERPASSWORD \
        --allow-root
fi

# Create run directory for php-fpm
mkdir -p /run/php

# Start PHP-FPM in foreground
exec /usr/sbin/php-fpm8.2 -F