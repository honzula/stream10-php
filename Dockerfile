FROM quay.io/centos/centos:stream10
MAINTAINER Honza Prokupek <honza@honzaprokupek.cz>

RUN dnf -y install dnf-utils

#Remi PHP
RUN dnf -y install http://rpms.remirepo.net/enterprise/remi-release-10.rpm
RUN dnf -y module reset php
RUN dnf -y module enable php:remi-8.4

#Percona repo
#RUN dnf -y install https://repo.percona.com/yum/percona-release-latest.noarch.rpm

#Base OS packages
RUN dnf -y install procps-ng httpd wget git php php-bcmath php-cli php-common php-dba php-dbg php-devel php-embedded php-gd php-gmp php-imap php-intl php-json php-ldap php-mbstring php-mysqlnd php-odbc php-xml php-pecl-zip php-soap php-pecl-redis4 php-phpiredis php-pecl-ssh2 php-pdo ca-certificates cronie mc php-mysqlnd php-pgsql mysql8.4

#MSMTP setup (after apache install)
RUN dnf -y install msmtp
RUN echo 1 > /usr/share/httpd/.msmtprc

RUN dnf -y clean all

#Honzaprokupek repos
RUN wget https://repo.honzaprokupek.cz/honzula-pkgs.repo -O /etc/yum.repos.d/honzula-pkgs.repo

#HTTP & PHP setup
RUN sed -i 's/CustomLog/#CustomLog/g' /etc/httpd/conf/httpd.conf
COPY BUILD/php-custom.ini /etc/php.d/98-php-custom.ini
COPY BUILD/httpd-custom.conf /etc/httpd/conf.d/httpd-custom.conf
COPY BUILD/00-remoteip.conf /etc/httpd/conf.modules.d/00-remoteip.conf
COPY BUILD/server-status.conf /etc/httpd/conf.modules.d/00-server-status.conf
COPY BUILD/php.conf /etc/httpd/conf.d/php.conf
#switch back to pre-fork
COPY BUILD/00-mpm.conf /etc/httpd/conf.modules.d/00-mpm.conf

#MSMTPS setup
ENV MSMTP_AUTH="off" MSMTP_TLS="off" MSMTP_SERVER="smtp.google.com" MSMTP_PORT="25" MSMTP_HOSTNAME="docker" APACHE_LOG_TO_FILE=false

EXPOSE 80

ADD BUILD/docker-entrypoint.sh /docker-entrypoint.sh

ENTRYPOINT [ "/docker-entrypoint.sh" ]
