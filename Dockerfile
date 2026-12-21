FROM php:8.3-fpm-alpine

RUN apk add --no-cache oniguruma-dev \
    && docker-php-ext-install pdo_mysql mbstring opcache bcmath

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer
WORKDIR /var/www/html
