
# Image PHP avec Apache
FROM php:8.3-apache

# Installation des extensions nécessaires à MySQL
RUN docker-php-ext-install pdo pdo_mysql

# Activation du module Apache pour les réécritures d'URL
RUN a2enmod rewrite

# Configuration du dossier public comme racine du site
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public

RUN sed -ri 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/sites-available/*.conf \
    && sed -ri 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/apache2.conf

# Copie du projet dans le conteneur
WORKDIR /var/www/html
COPY . /var/www/html

# Droits sur les images envoyées par les utilisateurs
RUN mkdir -p /var/www/html/public/uploads/recipes \
    && chown -R www-data:www-data /var/www/html/public/uploads

# Port Apache
EXPOSE 80
