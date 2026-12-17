# Image PHP avec Apache
FROM php:8.3-apache

# Extension pour que PHP parle à MySQL (absente par défaut)
RUN docker-php-ext-install pdo pdo_mysql

# Activation des réécritures d'URL
RUN a2enmod rewrite

# Apache doit servir public/, pas la racine du projet
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public
RUN sed -ri 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/sites-available/*.conf

# Autorise le .htaccess de public/ (sinon Apache l'ignore)
RUN printf '<Directory ${APACHE_DOCUMENT_ROOT}>\n    AllowOverride All\n    Require all granted\n</Directory>\n' \
    > /etc/apache2/conf-available/docroot.conf \
    && a2enconf docroot

WORKDIR /var/www/html
