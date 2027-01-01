FROM mcr.microsoft.com/devcontainers/php:8.5-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        libpq-dev \
        libzip-dev \
        libpng-dev \
        libjpeg62-turbo-dev \
        libfreetype6-dev \
        libicu-dev \
        libonig-dev \
        postgresql-client \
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
    && printf '%s\n' 'xdebug.mode=off' > /usr/local/etc/php/conf.d/zzz-xdebug.ini \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
