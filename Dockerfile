ARG PHP_TAG=8.5.14-cli-trixie

FROM php:${PHP_TAG}

# renovate: datasource=github-tags depName=krakjoe/pcov extractVersion=^v(?<version>.+)$
ARG PCOV_VERSION=1.0.12

RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update -q && \
    apt-get install -yq --no-install-recommends \
        git=1:2.47.3-0+deb13u1 \
        libicu-dev=76.1-4 \
        unzip=6.0-29+deb13u1 && \
    rm -rf /var/lib/apt/lists/* && \
    pecl install "pcov-${PCOV_VERSION}" && \
    docker-php-ext-enable pcov && \
    docker-php-ext-install intl

RUN echo 'memory_limit=512M' > /usr/local/etc/php/conf.d/docker-php-memlimit.ini

COPY --from=composer:2.11.4 /usr/bin/composer /usr/local/bin/composer

# Configure www-data user
ARG UID=1000
ARG GID=1000
RUN usermod --uid "$UID" www-data && groupmod --gid "$GID" www-data && chown www-data:www-data /var/www
USER ${UID}:${GID}
WORKDIR /var/www/html

HEALTHCHECK CMD ["php", "-r", "exit(extension_loaded('intl') && extension_loaded('pcov') ? 0 : 1);"]
