FROM php:8.4-fpm

# Instalar extensões PHP necessárias para o Laravel
RUN apt-get update && apt-get install -y \
    libpng-dev libjpeg-dev libfreetype6-dev \
    libzip-dev zip unzip git curl libonig-dev \
    && docker-php-ext-install pdo_mysql mbstring zip exif pcntl gd bcmath

# Instalar e habilitar Redis
RUN pecl install redis && docker-php-ext-enable redis

# Trazer o Composer da imagem oficial
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

WORKDIR /var/www
