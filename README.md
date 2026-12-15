# Podman Quadlet configuration files

## containers.conf.d

The configuration files in this directory should be copied to
`/etc/containers/containers.conf.d`

* *dns-redirect.conf* - Redirects aardvark-dns port 53 to avoid conflict with PiHole
* *journald.conf* - Tell podman to use journald for logging

## dns-pihole

This pod starts two containers, PiHole to block advertising and named as
backend to resolve hosts in the local network.
