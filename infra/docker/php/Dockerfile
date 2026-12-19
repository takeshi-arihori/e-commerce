FROM php:8.5-fpm AS base

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        git \
        unzip \
        libzip-dev \
        libpng-dev \
        libjpeg62-turbo-dev \
        libfreetype6-dev \
        libicu-dev \
        libonig-dev \
        libpq-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" \
        pdo_pgsql \
        mbstring \
        zip \
        intl \
        gd \
        bcmath \
        exif \
        pcntl \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

FROM base AS development

RUN pecl install xdebug \
    && docker-php-ext-enable xdebug

COPY infra/docker/php/php.ini /usr/local/etc/php/conf.d/99-custom.ini
COPY infra/docker/php/xdebug.ini /usr/local/etc/php/conf.d/99-xdebug.ini

FROM base AS production

COPY infra/docker/php/php.ini /usr/local/etc/php/conf.d/99-custom.ini

COPY backend/composer.json backend/composer.lock ./
RUN composer install \
        --no-dev \
        --no-scripts \
        --no-autoloader \
        --prefer-dist \
        --no-interaction

COPY backend/ ./

RUN composer dump-autoload --optimize --no-dev --classmap-authoritative \
    && mkdir -p storage/framework/cache storage/framework/sessions storage/framework/views storage/logs bootstrap/cache \
    && chown -R www-data:www-data storage bootstrap/cache
