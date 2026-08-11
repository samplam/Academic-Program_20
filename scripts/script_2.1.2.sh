#!/bin/bash

if ! dpkg-query -s avahi-daemon &>/dev/null; then
    echo PASS
else
    if systemctl is-enabled avahi-daemon.socket avahi-daemon.service 2>/dev/null | grep -q 'enabled'; then
        echo FAIL
    else
        if systemctl is-active avahi-daemon.socket avahi-daemon.service 2>/dev/null | grep -q '^active'; then
            echo FAIL
        else
            echo PASS
        fi
    fi
fi