# use the official php image with apache
FROM php:8.4-apache

# enable the rewrite module
RUN a2enmod rewrite

# install the necessary dependencies
RUN apt-get update && apt-get install -y \
    libonig-dev \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libwebp-dev \
    libfreetype6-dev \
    jpegoptim optipng pngquant gifsicle \
    unzip \
    libcurl4-openssl-dev \
    libxml2-dev \
    libzip-dev \
    && rm -rf /var/lib/apt/lists/*

# install the necessary php extensions
RUN docker-php-ext-install -j$(nproc) \
    pdo_mysql \
    mbstring \
    gd \
    zip \
    json \
    curl \
    xml \
    bcmath \
    opcache \
    intl


# copy the source code to the container
COPY ./src /var/www/html/

# change the owner of the files to the apache user
RUN chown -R www-data:www-data /var/www/html/