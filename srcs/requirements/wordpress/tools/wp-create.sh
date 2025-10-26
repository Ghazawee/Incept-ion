#!/bin/bash

echo "Waiting for MariaDB to be ready ...."
until mariadb -h mariadb -u"${DB_USER}" -p"${DB_PASS}" "${DB_NAME}" -e "SELECT 1" >/dev/null 2>&1; do
    echo "MariaDB is unavailable - sleeping"
    sleep 3
done

echo "MariaDB is up - continuing ..."

if [ ! -f "/var/www/wp-config.php" ]; then
    echo "Creating wp-config.php file ..."
    sh /var/www/wp-config-create.sh
fi

if ! wp core is-installed --allow-root --path=/var/www 2>/dev/null; then
    echo "Installing WordPress ..."
    
    wp core install \
        --url="${DOMAIN_NAME}" \
        --title="Inception Worm" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASS}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --skip-email \
        --allow-root \
        --path=/var/www
    
    echo "WordPress installed successfully."

    echo "Creating WordPress user ..."
    wp user create "${WP_USER}" "${WP_USER_EMAIL}" \
        --user_pass="${WP_USER_PASS}" \
        --role="author" \
        --allow-root \
        --path=/var/www
    
    echo "WordPress user created successfully."
else
    echo "WordPress is already installed."
fi

echo "Starting PHP-FPM ..."
exec /usr/sbin/php-fpm8.2 -F