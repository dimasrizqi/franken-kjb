FROM ubuntu:24.04

# Set non-interactive mode
ENV DEBIAN_FRONTEND=noninteractive

# Update & install basic dependencies
RUN apt-get update && apt-get install -y \
    software-properties-common \
    curl \
    wget \
    unzip \
    git \
    nano \
    ca-certificates \
    supervisor \
    && rm -rf /var/lib/apt/lists/*

# Tambahkan repository PHP 8.3 (ondrej/php)
RUN add-apt-repository ppa:ondrej/php -y && apt-get update

# Install PHP 8.3 + ekstensi umum
RUN apt-get install -y \
    php8.3 \
    php8.3-cli \
    php8.3-common \
    php8.3-fpm \
    php8.3-mysql \
    php8.3-pgsql \
    php8.3-sqlite3 \
    php8.3-redis \
    php8.3-memcached \
    php8.3-bcmath \
    php8.3-bz2 \
    php8.3-curl \
    php8.3-dba \
    php8.3-enchant \
    php8.3-gd \
    php8.3-gmp \
    php8.3-imap \
    php8.3-intl \
    php8.3-ldap \
    php8.3-mbstring \
    php8.3-odbc \
    php8.3-opcache \
    php8.3-pcov \
    php8.3-readline \
    php8.3-snmp \
    php8.3-soap \
    php8.3-sybase \
    php8.3-tidy \
    php8.3-xml \
    php8.3-xmlrpc \
    php8.3-xsl \
    php8.3-zip \
    php8.3-imagick \
    php8.3-msgpack \
    php8.3-igbinary \
    && rm -rf /var/lib/apt/lists/*

# Install FrankenPHP (binary release)
RUN curl -L https://github.com/dunglas/frankenphp/releases/latest/download/frankenphp-linux-x86_64 \
    -o /usr/local/bin/frankenphp \
    && chmod +x /usr/local/bin/frankenphp

WORKDIR /tmp
COPY config/Caddyfile /var/Caddyfile
COPY app/ /var/www/html
EXPOSE 80

RUN mkdir -p /etc/supervisor/conf.d
COPY config/supervisord.conf /etc/supervisor/conf.d/supervisord.conf

CMD ["/usr/bin/supervisord", "-n", "-c", "/etc/supervisor/conf.d/supervisord.conf"]

