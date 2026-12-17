#!/bin/bash
#
# Install the podman quadlet configurations.
#
# Usage: [DISTDIR=/path/to/root] ./install.sh
#
# - containers.conf.d/*        -> /etc/containers/containers.conf.d
# - <dir>/*                    -> /etc/containers/systemd
# - <dir>/default/*            -> /etc/default
# - <dir>/libexec/*            -> /usr/libexec
# - <dir>/systemd/*            -> /usr/lib/systemd/system
# - <dir>/sysusers.d/*         -> /usr/lib/sysusers.d
# - <dir>/tmpfiles.d/*         -> /usr/lib/tmpfiles.d

set -euo pipefail

DISTDIR="${DISTDIR:-}"
# Strip trailing slash to avoid double slashes in paths
DISTDIR="${DISTDIR%/}"

SRCDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# install_files <mode> <destdir> <file>...
install_files() {
    local mode="$1"
    local dest="$2"
    shift 2

    [ $# -eq 0 ] && return 0

    install -d -m 0755 "${DISTDIR}${dest}"
    for f in "$@"; do
        echo "Installing ${f#"${SRCDIR}"/} -> ${DISTDIR}${dest}/"
        install -m "$mode" "$f" "${DISTDIR}${dest}/"
    done
}

# install_dir <mode> <destdir> <srcdir>
# Installs all regular files directly inside srcdir.
install_dir() {
    local mode="$1"
    local dest="$2"
    local src="$3"
    local files=()
    local f

    [ -d "$src" ] || return 0

    for f in "$src"/*; do
        [ -f "$f" ] || continue
        files+=("$f")
    done
    install_files "$mode" "$dest" "${files[@]}"
}

shopt -s nullglob

# containers.conf.d
install_dir 0644 /etc/containers/containers.conf.d "${SRCDIR}/containers.conf.d"

# All other directories
for dir in "${SRCDIR}"/*/; do
    dir="${dir%/}"
    name="$(basename "$dir")"

    [ "$name" = "containers.conf.d" ] && continue

    # Quadlet files
    files=()
    for f in "$dir"/*; do
        [ -f "$f" ] || continue
        [ "$(basename "$f")" = "podman_create_secrets.sh" ] && continue
        files+=("$f")
    done
    install_files 0644 /etc/containers/systemd "${files[@]}"

    # Subdirectories
    for sub in "$dir"/*/; do
        sub="${sub%/}"
        case "$(basename "$sub")" in
            default)
                install_dir 0644 /etc/default "$sub"
                ;;
            libexec)
                install_dir 0755 /usr/libexec "$sub"
                ;;
            systemd)
                install_dir 0644 /usr/lib/systemd/system "$sub"
                ;;
            sysusers.d)
                install_dir 0644 /usr/lib/sysusers.d "$sub"
                ;;
            tmpfiles.d)
                install_dir 0644 /usr/lib/tmpfiles.d "$sub"
                ;;
            *)
                echo "WARNING: ignoring unknown directory ${sub#"${SRCDIR}"/}" >&2
                ;;
        esac
    done
done
