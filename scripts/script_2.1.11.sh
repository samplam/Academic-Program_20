#!/bin/bash

if ! dpkg-query -s cups &>/dev/null; then
    echo PASS
else
    if systemctl is-enabled cups.socket cups.service 2>/dev/null | grep -q 'enabled'; then
        echo FAIL
    else
        if systemctl is-active cups.socket cups.service 2>/dev/null | grep -q '^active'; then
            echo FAIL
        else
            echo PASS
        fi
    fi
fi