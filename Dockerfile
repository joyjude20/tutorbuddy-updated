FROM php:8.3-apache
RUN docker-php-ext-install pdo_mysql
ENV APACHE_DOCUMENT_ROOT=/var/www/application/public
RUN sed -ri 's!/var/www/html!/var/www/application/public!g' /etc/apache2/sites-available/000-default.conf /etc/apache2/apache2.conf \
 && a2enmod headers
COPY application/ /var/www/application/
RUN chown -R www-data:www-data /var/www/application
EXPOSE 80
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 CMD php -r '$$s=@file_get_contents("http://127.0.0.1/"); exit($$s===false?1:0);'
