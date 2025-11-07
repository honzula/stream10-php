### centos9-PHP83 ###
### Interbase/firebird NENI podpora! ###
### Neni pridane libxl nutne zbuildovat ###

Kontejner podporuje nasledujici promene
Nastaveni pro SMTP
 - SSMTP_TLS: "NO"
 - SSMTP_SERVER: "10.1.1.122"
 - SSMTP_PORT: "25"
 - SSMTP_HOSTNAME: "localhost"
 
Nastaveni logovani Apache
 - APACHE_LOG_TO_FILE: true/false   true zapne logovani do /var/log/httpd/


#DODELAT
nahrada ssmtp - neni od EL8
msodbc - pro php praci s mssql
Percona-release - nevim jestli bude treba
