FROM php:8.3-apache
RUN a2enmod ssl headers \
 && a2dissite 000-default \
 && printf 'ServerTokens Prod\nServerSignature Off\nTraceEnable Off\n' > /etc/apache2/conf-available/hardening.conf \
 && a2enconf hardening \
 && echo 'expose_php=Off' > /usr/local/etc/php/conf.d/hardening.ini
