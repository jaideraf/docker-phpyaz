# This is the Dockerfile for jaideraf/phpyaz
FROM php:8.6-apache

# set timezone
ENV TZ=America/Sao_Paulo
RUN set -eux; \
    ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

WORKDIR /opt

# add repository, update packages and install dependencies
RUN apt-get update && apt-get install -y \
    gnupg2 \
    wget \
    && rm -rf /var/lib/apt/lists/*

RUN wget "http://archive.ubuntu.com/ubuntu/pool/main/i/icu/libicu78_78.2-2ubuntu1_amd64.deb"
RUN wget "http://archive.ubuntu.com/ubuntu/pool/main/libx/libxml2/libxml2-16_2.15.2+dfsg-0.1_amd64.deb"
RUN dpkg -i libicu78_78.2-2ubuntu1_amd64.deb libxml2-16_2.15.2+dfsg-0.1_amd64.deb ; \
    rm libicu78_78.2-2ubuntu1_amd64.deb libxml2-16_2.15.2+dfsg-0.1_amd64.deb

RUN echo "deb [signed-by=/usr/share/keyrings/indexdata.gpg] https://ftp.indexdata.com/ubuntu resolute main" \
    | tee -a /etc/apt/sources.list \
    && wget -qO - https://ftp.indexdata.com/debian/indexdata.asc \
    | gpg --dearmor | tee /usr/share/keyrings/indexdata.gpg >/dev/null

# install YAZ and the phpyaz extension
RUN --mount=type=bind,from=ghcr.io/php/pie:1.6.4-bin,source=/pie,target=/usr/local/bin/pie \
    set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        libyaz5-dev \
        unzip \
        yaz \
        yaz-icu; \
    pie install --no-cache indexdata/yaz:1.2.6; \
    apt-get purge -y unzip; \
    rm -rf /var/lib/apt/lists/* /root/.pie

# install intl extension
RUN docker-php-ext-configure intl
RUN docker-php-ext-install intl

WORKDIR /var/www/html