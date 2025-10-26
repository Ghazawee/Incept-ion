FROM debian:bookworm

ARG DB_NAME
ARG DB_USER
ARG DB_PASS

RUN apt-get update && apt-get install -y \
    php8.2-fpm \
    php8.2-mysqli \
    php8.2-curl \
    php8.2-dom \
    php8.2-exif \
    php8.2-fileinfo \
    php8.2-mbstring \
    php8.2-xml \
    php8.2-zip \
    mariadb-client \
    wget \
    unzip \
    bash \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*


RUN sed -i "s|listen = /run/php/php8.2-fpm.sock|listen = 9000|g" \
    /etc/php/8.2/fpm/pool.d/www.conf \
    && sed -i "s|;listen.owner = www-data|listen.owner = www-data|g" \
    /etc/php/8.2/fpm/pool.d/www.conf \
    && sed -i "s|;listen.group = www-data|listen.group = www-data|g" \
    /etc/php/8.2/fpm/pool.d/www.conf


WORKDIR /var/www

RUN wget https://wordpress.org/latest.zip && \
    unzip latest.zip && \
    cp -rf wordpress/* . && \
    rm -rf wordpress latest.zip

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar &&\
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp

COPY ./requirements/wordpress/conf/wp-config-create.sh .
RUN sh wp-config-create.sh && rm wp-config-create.sh && \
    chmod -R 0777 wp-content/

COPY ./requirements/wordpress/tools/wp-create.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/wp-create.sh

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/wp-create.sh"]





