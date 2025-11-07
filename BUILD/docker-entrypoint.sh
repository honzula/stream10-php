#!/bin/bash

set -e

#setup MSMTP from Dockerfile
cat << EOF > /usr/share/httpd/.msmtprc
host "$MSMTP_SERVER"
port $MSMTP_PORT
auth $MSMTP_AUTH
tls $MSMTP_TLS
from $MSMTP_HOSTNAME

EOF

chmod 600 /usr/share/httpd/.msmtprc

if [ $APACHE_LOG_TO_FILE = false ]
then
echo '
ErrorLog /dev/stdout
#TransferLog /dev/stdout
CustomLog /dev/stdout combined
' > /etc/httpd/conf.d/logs-axfone.conf 

else

echo '
LogFormat "%a %l %u %t \"%r\" %>s %b \"%{Referer}i\" \"%{User-Agent}i\" \"%{cookie}i\"  %D" CombinedWithCookie
LogFormat "%a %l %u %t \"%r\" %>s %b \"%{Referer}i\" \"%{User-Agent}i\"" combined
LogFormat "%a %l %u %t \"%r\" %>s %b" common
LogFormat "%{Referer}i -> %U" referer
LogFormat "%{User-agent}i" agent

ErrorLog logs/error.log
CustomLog logs/access.log combined
' > /etc/httpd/conf.d/logs-custom.conf 

fi

#if $1 empty run httpd
if [ -z "$1" ]; then httpd -e info -DFOREGROUND; fi

exec "$@"
