# Podman Quadlet configuration files

## containers.conf.d

The configuration files in this directory should be copied to
`/etc/containers/containers.conf.d`

* **dns-redirect.conf** - Redirects aardvark-dns port 53 to avoid conflict with PiHole
* **journald.conf** - Tell podman to use journald for logging

## common

This directory contains common config files like for the IPv6 network.

## certbot-renew

This directory runs certbot to renew certificates daily with a
systemd.timer.

## dhcp-server

This pod starts two dhcp server: one for IPv4 and one for IPv6.

## dns-pihole

This pod starts two containers, PiHole to block advertising and named as
backend to resolve hosts in the local network.

## influxdb2

The InfluxDB v2 as container.

## nginx

Run a nginx container.

## minidlna

Run a MiniDLNA server as container.

## monitoring

This directory contains several containers collecting metrics and grafana
to show them.

## mqtt

This pod starts a MQTT broker and several tools to collect data from
devices sending their data via MQTT, like Shellies and Sonoff Zigbee.
Additional, there are "timer" and "actions" container to send MQTT
messages at a specified time and react on MQTT messages.

## mws

Run a container with Mini Web Server (mws) acting as reverse proxy.

## openldap

This pod starts the OpenLDAP server and additional ldap-ui on
localhost port 5000.

## wireguard

A wireguard server.
