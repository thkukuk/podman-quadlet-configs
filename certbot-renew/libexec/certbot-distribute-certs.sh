#!/bin/sh

if [ -d /srv/mosquitto ]; then
    mkdir -m 0700 -p /srv/mosquitto/certs
    cp -RLv /srv/certbot/etc/live/* /srv/mosquitto/certs/
    chown -R mosquitto:mosquitto /srv/mosquitto/certs/
fi

if [ -d /srv/openldap ]; then
    mkdir -m 0700 -p /srv/openldap/certs
    cp -RLv /srv/certbot/etc/live/* /srv/openldap/certs/
    chown -R openldap:openldap /srv/openldap/certs/
fi
