#!/bin/sh

# distribute_certs <service> <owner>
# Copy the live certificates to /srv/<service>/certs if the service exists
distribute_certs() {
    service="$1"
    owner="$2"
    dest="/srv/${service}/certs"

    [ -d "/srv/${service}" ] || return 0

    mkdir -m 0700 -p "${dest}"
    cp -RLv /srv/certbot/etc/live/* "${dest}/"
    chown -R "${owner}" "${dest}/"
}

distribute_certs mosquitto mosquitto:mosquitto
distribute_certs openldap openldap:openldap
distribute_certs postfix root:root
distribute_certs dovecot root:root
distribute_certs mws root:root
distribute_certs daikin-ac-webui root:root
