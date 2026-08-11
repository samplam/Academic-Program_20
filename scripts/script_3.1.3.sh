#!/bin/bash

if ! dpkg-query -s bluez &>/dev/null; then
    echo PASS
else
    if systemctl is-enabled bluetooth.service 2>/dev/null | grep -q 'enabled'; then
        echo FAIL
    else
        if systemctl is-active bluetooth.service 2>/dev/null | grep -q '^active'; then
            echo FAIL
        else
            echo PASS
        fi
    fi
fi