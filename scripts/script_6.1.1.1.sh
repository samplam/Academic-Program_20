#!/bin/bash

if systemctl is-enabled systemd-journald.service | grep -q 'static'; then
    if systemctl is-active systemd-journald.service | grep -q '^active'; then
        echo PASS
    else
        echo FAIL
    fi
else
    echo FAIL
fi