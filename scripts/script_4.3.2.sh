#!/bin/bash

if ! dpkg-query -s ufw &>/dev/null; then
    echo PASS
else
    if ufw status | grep -q 'Status: inactive'; then
        if systemctl is-enabled ufw.service | grep -q 'masked'; then
            echo PASS
        else
            echo FAIL
        fi
    else
        echo FAIL
    fi
fi