#!/bin/bash

if systemctl is-enabled ufw.service | grep -q 'enabled'; then
    if systemctl is-active ufw.service | grep -q '^active'; then
        if ufw status | grep -q 'Status: active'; then
            echo PASS
        else
            echo FAIL
        fi
    else
        echo FAIL
    fi
else
    echo FAIL
fi