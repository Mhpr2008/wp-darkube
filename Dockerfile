FROM wordpress:php8.2-apache

RUN a2enmod rewrite proxy proxy_http proxy_wstunnel headers

RUN docker-php-ext-install sockets

RUN sed -i 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf
