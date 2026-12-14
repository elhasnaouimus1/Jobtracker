#!/bin/sh
set -e
sed -i "s/Listen 80/Listen ${PORT:-80}/" /etc/apache2/ports.conf
sed -i "s/<VirtualHost \*:80>/<VirtualHost *:${PORT:-80}>/" /etc/apache2/sites-available/000-default.conf

php bin/console doctrine:migrations:migrate --no-interaction --allow-no-migration
php bin/console cache:warmup
chown -R www-data:www-data var
exec apache2-foreground