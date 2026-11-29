# =========================================================
# JeansSync · BACKEND (API en PHP 8.2 + Apache)
# Variables de entorno: ver .env.example
# =========================================================
FROM php:8.2-apache

RUN docker-php-ext-install pdo_mysql \
 && a2enmod headers

COPY docker/apache-jeanssync.conf /etc/apache2/conf-available/jeanssync.conf
RUN a2enconf jeanssync

COPY . /var/www/html/

# Fotos que sube el administrador desde el panel.
RUN mkdir -p /var/www/html/assets/img/productos \
 && chown -R www-data:www-data /var/www/html/assets/img/productos

EXPOSE 80
