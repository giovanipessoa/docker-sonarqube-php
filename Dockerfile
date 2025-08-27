# use the official php image with apache
FROM php:8.4-apache

# enable the rewrite module
RUN a2enmod rewrite

# copy the source code to the container
COPY ./src /var/www/html/

# change the owner of the files to the apache user
RUN chown -R www-data:www-data /var/www/html/