ARG VERSION=8

FROM php:${VERSION}-cli-trixie

RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update -q && \
    apt-get install -yq --no-install-recommends git=1:2.47.* unzip=6.0-* libicu-dev=76.* && \
    rm -rf /var/lib/apt/lists/* && \
    pecl install pcov && \
    docker-php-ext-enable pcov && \
    docker-php-ext-install intl

RUN echo 'memory_limit=512M' > /usr/local/etc/php/conf.d/docker-php-memlimit.ini

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

# Configure www-data user
ARG UID=1000
ARG GID=1000
RUN usermod --uid "$UID" www-data && groupmod --gid "$GID" www-data && chown www-data:www-data /var/www
USER ${UID}:${GID}
WORKDIR /var/www/html

HEALTHCHECK CMD ["php", "-r", "exit(extension_loaded('intl') && extension_loaded('pcov') ? 0 : 1);"]
