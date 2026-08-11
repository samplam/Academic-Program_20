#!/bin/bash

if systemctl is-enabled rsyslog | grep -q 'enabled'; then
    if systemctl is-active rsyslog.service | grep -q '^active'; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi