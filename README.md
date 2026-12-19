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

## dns-pihole

This pod starts two containers, PiHole to block advertising and named as
backend to resolve hosts in the local network.

## fritzinfluxdb

Container running fritzinfluxdb, which reads the status from a FrithBox and
writes the result into InfluxDB.

## influxdb2

The InfluxDB v2 as container

## mqtt

This pod starts a MQTT broker and several tools to collect data from
devices sending their data via MQTT, like Shellies and Sonoff Zigbee.
Additional, there are "timer" and "actions" container to send MQTT
messages at a specified time and react on MQTT messages.

## openldap

This pod starts the OpenLDAP server and additional ldap-ui on
localhost port 5000.

## prom_metrics2influxdb

This container collects prometheus metrics and stores them in an
InfluxDB database.

## wireguard

A wireguard server

## zigbee2mqtt

A zigbee to MQTT bridge. This requires the mqtt-broker running from the
mqtt.pod.
