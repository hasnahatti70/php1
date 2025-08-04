# Étape 1 : Image de base officielle PHP avec Apache
FROM php:8.1-apache

# Copier tous les fichiers dans le dossier par défaut d'Apache
COPY . /var/www/html/

# Activer l'affichage des erreurs (utile en dev)
RUN echo "display_errors=On" >> /usr/local/etc/php/conf.d/docker-php.ini \
&& echo "error_reporting=E_ALL" >> /usr/local/etc/php/conf.d/docker-php.ini

# Donner les bons droits
RUN chown -R www-data:www-data /var/www/html
#CMD ["php", "-S", "0.0.0.0:8080", "-t", "/var/www/html"]
EXPOSE 8080
CMD ["php", "-S", "0.0.0.0:8080", "BasicCalculator.php"]