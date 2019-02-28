FROM lucidprogrammer/heroku-simplesaml
MAINTAINER Lucid Programmer <lucidprogrammer@hotmail.com>
ENV PORT 80
# changes to the default config files
COPY config.php /app/saml/config/config.php
#
RUN touch /app/saml/modules/exampleauth/enable
COPY authsources.php /app/saml/config/authsources.php

RUN mkdir -p /app/saml/cert
COPY cert/ /app/saml/cert
RUN chmod -R 777 /app/saml/log
# this idp's configuration
COPY saml20-idp-hosted.php /app/saml/metadata/saml20-idp-hosted.php
