#!/bin/bash

if dpkg-query -s apache2 &>/dev/null || dpkg-query -s nginx &>/dev/null; then
    if systemctl is-enabled apache2.socket apache2.service nginx.service 2>/dev/null | grep -q 'enabled'; then
        echo FAIL
    else
        if systemctl is-active apache2.socket apache2.service nginx.service 2>/dev/null | grep -q '^active'; then
            echo FAIL
        else
            echo PASS
        fi
    fi
else
    echo PASS
fi